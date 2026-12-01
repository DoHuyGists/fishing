<script setup lang="ts">
import { useGameCatalogRefresh } from "../../../composables/useGameCatalogRefresh";
import type { CurrencyConversionRate } from "../../../types/model/currency";
import { getFormattingLocale } from "../../../i18n";
import { t as tr } from "../../../i18n";

import { onMounted, ref } from "vue";
import { useCurrencyStore } from "../../../stores/player-currency-store.ts";
import { useToast } from "../../../composables/useToast";

import PaymentConfirmation from "../../shared/PaymentConfirmation.vue";
import Cash from "../player-currency/Cash.vue";
import Shells from "../player-currency/Shells.vue";
import Tickets from "../player-currency/Tickets.vue";

useGameCatalogRefresh(["rates"]);

const currencyStore = useCurrencyStore();
const toast = useToast();
const currencies = { cash: Cash, shells: Shells, tickets: Tickets };
const pendingConversion = ref<{
  rate: CurrencyConversionRate;
  batches: number;
  cost: number;
  received: number;
} | null>(null);

function requestConversion(rate: CurrencyConversionRate) {
  if (pendingConversion.value || !currencyStore.canConvert(rate)) return;
  pendingConversion.value = { rate: { ...rate }, ...currencyStore.conversionAmounts(rate) };
}

function dismissConfirmation() {
  if (!currencyStore.converting) pendingConversion.value = null;
}

async function confirmConversion() {
  const pending = pendingConversion.value;
  if (!pending || currencyStore.converting) return;
  if (
    !currencyStore.canConvert(pending.rate) ||
    currencyStore.conversionAmounts(pending.rate).batches !== pending.batches
  ) {
    pendingConversion.value = null;
    toast.warning(tr("CurrencyConvertTable.thong_tin_quy_doi_da_thay_doi_vui_long_kiem_tra_so_goi_va_so_du_"));
    return;
  }
  await currencyStore.convertCurrency(pending.rate);
  pendingConversion.value = null;
}

onMounted(() => {
  void currencyStore.fetchConversionRates();
  void currencyStore.fetchCurrency();
});
</script>

<template>
  <section
    :aria-label="tr('CurrencyConvertTable.quy_doi_tien_te')"
    class="slide-fade-in from-left player-content-in min-w-0 w-full rounded-2xl border border-border-default bg-surface p-4 text-content sm:p-6"
  >
    <div class="text-lg font-bold">{{ tr("CurrencyConvertTable.quy_doi_tien_te") }}</div>

    <div v-if="currencyStore.conversionRatesLoading" role="status" class="mt-4 text-sm">
      {{ tr("CurrencyConvertTable.dang_tai_ty_gia") }}
    </div>
    <div v-else-if="currencyStore.conversionRatesError" role="alert" class="mt-4 text-sm text-danger">
      {{ currencyStore.conversionRatesError }}
      <button type="button" class="ml-2 underline" @click="currencyStore.fetchConversionRates()">
        {{ tr("Maintenance.thu_lai") }}
      </button>
    </div>
    <div v-else-if="!currencyStore.conversionRates.length" class="mt-4 text-sm">
      {{ tr("CurrencyConvertTable.chua_co_ty_gia_quy_doi_duoc_kich_hoat") }}
    </div>
    <div v-else class="conversion-layout mt-4">
      <table class="conversion-table w-full text-left text-sm">
        <caption class="sr-only">
          {{
            tr("CurrencyConvertTable.menh_gia_va_so_luong_quy_doi_tien_vo_so_va_ve")
          }}
        </caption>
        <thead>
          <tr class="border-b border-border-default">
            <th scope="col" class="w-[20%] whitespace-nowrap px-2 py-3">
              {{ tr("CurrencyConvertTable.chi_moi_goi") }}
            </th>
            <th scope="col" class="w-[18%] whitespace-nowrap px-2 py-3">
              {{ tr("CurrencyConvertTable.nhan_moi_goi") }}
            </th>
            <th scope="col" class="w-[16%] whitespace-nowrap px-2 py-3">{{ tr("CurrencyConvertTable.so_goi") }}</th>
            <th scope="col" class="px-2 py-3">{{ tr("CurrencyConvertTable.tong_quy_doi") }}</th>
            <th scope="col" class="w-px px-2 py-3">
              <span class="sr-only">{{ tr("CurrencyConvertTable.thao_tac") }}</span>
            </th>
          </tr>
        </thead>
        <tbody>
          <tr
            v-for="rate in currencyStore.conversionRates"
            :key="`${rate.source_currency}-${rate.target_currency}`"
            class="border-b border-border-default last:border-0"
          >
            <td class="px-2 py-3">
              <span class="conversion-label">{{ tr("CurrencyConvertTable.chi_moi_goi") }}</span>
              <component :is="currencies[rate.source_currency]" :amount="rate.source_amount" :size="22" />
            </td>
            <td class="px-2 py-3">
              <span class="conversion-label">{{ tr("CurrencyConvertTable.nhan_moi_goi") }}</span>
              <component :is="currencies[rate.target_currency]" :amount="rate.target_amount" :size="22" />
            </td>
            <td class="px-2 py-3">
              <label :for="`convert-${rate.source_currency}-${rate.target_currency}`" class="conversion-label">{{ tr("CurrencyConvertTable.so_goi") }}</label>
              <div class="flex items-center gap-1">
                <button
                  type="button"
                  :aria-label="tr('CurrencyConvertTable.giam_so_goi')"
                  :aria-controls="`convert-${rate.source_currency}-${rate.target_currency}`"
                  :disabled="
                    currencyStore.converting ||
                    !!pendingConversion ||
                    currencyStore.conversionAmounts(rate).batches <= 1
                  "
                  class="flex size-11 shrink-0 items-center justify-center rounded-lg border border-border-default bg-white text-lg font-bold hover:bg-surface focus-visible:outline-2 focus-visible:outline-accent disabled:cursor-not-allowed disabled:opacity-50"
                  @click="currencyStore.adjustConversionBatches(rate, -1)"
                >
                  −
                </button>
                <input
                  :id="`convert-${rate.source_currency}-${rate.target_currency}`"
                  v-model.number="currencyStore.conversionBatches[`${rate.source_currency}-${rate.target_currency}`]"
                  type="number"
                  min="1"
                  step="1"
                  :aria-label="
                    tr('CurrencyConvertTable.so_goi_value0_sang_value1', {
                      value0: rate.source_currency,
                      value1: rate.target_currency,
                    })
                  "
                  :disabled="currencyStore.converting || !!pendingConversion"
                  class="min-h-11 w-20 rounded-lg border border-border-default bg-white px-2 py-2 text-center outline-none focus:border-accent focus:ring-2 focus:ring-accent/15 disabled:opacity-50"
                />
                <button
                  type="button"
                  :aria-label="tr('CurrencyConvertTable.tang_so_goi')"
                  :aria-controls="`convert-${rate.source_currency}-${rate.target_currency}`"
                  :disabled="
                    currencyStore.converting ||
                    !!pendingConversion ||
                    currencyStore.conversionAmounts(rate).batches >= Number.MAX_SAFE_INTEGER
                  "
                  class="flex size-11 shrink-0 items-center justify-center rounded-lg border border-border-default bg-white text-lg font-bold hover:bg-surface focus-visible:outline-2 focus-visible:outline-accent disabled:cursor-not-allowed disabled:opacity-50"
                  @click="currencyStore.adjustConversionBatches(rate, 1)"
                >
                  +
                </button>
              </div>
            </td>
            <td class="px-2 py-3">
              <span class="conversion-label">{{ tr("CurrencyConvertTable.tong_quy_doi") }}</span>
              <div
                v-if="currencyStore.hasValidConversionAmounts(rate)"
                class="flex flex-wrap items-center gap-1"
              >
                <component
                  :is="currencies[rate.source_currency]"
                  :amount="currencyStore.conversionAmounts(rate).cost"
                  :size="20"
                />
                <span :aria-label="tr('CurrencyConvertTable.doi_thanh')">→</span>
                <component
                  :is="currencies[rate.target_currency]"
                  :amount="currencyStore.conversionAmounts(rate).received"
                  :size="20"
                />
              </div>
              <span v-else class="text-xs text-danger">{{
                tr("CurrencyConvertTable.so_goi_phai_la_so_nguyen_duong_va_tong_quy_doi_trong_gioi_han_ch")
              }}</span>
            </td>
            <td class="px-2 py-3">
              <button
                type="button"
                :disabled="!currencyStore.canConvert(rate) || !!pendingConversion"
                class="min-h-11 whitespace-nowrap rounded-lg bg-accent px-3 py-2 font-bold text-white hover:bg-accent disabled:cursor-not-allowed disabled:opacity-50"
                @click="requestConversion(rate)"
              >
                {{
                  currencyStore.converting ? tr("CurrencyConvertTable.dang_doi") : tr("CurrencyConvertTable.quy_doi")
                }}
              </button>
            </td>
          </tr>
        </tbody>
      </table>
    </div>
    <div v-if="currencyStore.error" role="alert" class="mt-4 text-sm text-danger">
      {{ currencyStore.error }}
      <button
        type="button"
        class="ml-2 underline"
        :disabled="currencyStore.loading"
        @click="currencyStore.fetchCurrency()"
      >
        {{ tr("CurrencyConvertTable.tai_lai_so_du") }}
      </button>
    </div>
  </section>
  <PaymentConfirmation
    v-if="pendingConversion"
    :title="tr('CurrencyConvertTable.xac_nhan_quy_doi')"
    :currency="pendingConversion.rate.source_currency"
    :balance="currencyStore[pendingConversion.rate.source_currency]"
    :total="pendingConversion.cost"
    :confirm-text="tr('Fishfarm.xac_nhan')"
    :busy-text="tr('CurrencyConvertTable.dang_doi')"
    :busy="currencyStore.converting"
    :disabled="!currencyStore.canConvert(pendingConversion.rate)"
    @cancel="dismissConfirmation"
    @confirm="confirmConversion"
  >
    <div class="text-sm">
      {{ tr("CurrencyConvertTable.ban_muon_quy_doi") }}
      {{ pendingConversion.batches.toLocaleString(getFormattingLocale()) }} {{ tr("CurrencyConvertTable.goi") }}
    </div>
    <template #after-summary>
      <div class="flex flex-wrap items-center gap-2 rounded-lg border border-border-default bg-surface p-3 text-sm">
        <component
          :is="currencies[pendingConversion.rate.source_currency]"
          :amount="pendingConversion.cost"
          :size="22"
          :interactive="false"
        />
        <span :aria-label="tr('CurrencyConvertTable.doi_thanh')">→</span>
        <component
          :is="currencies[pendingConversion.rate.target_currency]"
          :amount="pendingConversion.received"
          :size="22"
          :interactive="false"
        />
      </div>
    </template>
  </PaymentConfirmation>
</template>

<style scoped>
.conversion-layout {
  container-type: inline-size;
}

.conversion-label {
  display: none;
}

@container (max-width: 48rem) {
  .conversion-table,
  .conversion-table tbody {
    display: block;
  }

  .conversion-table thead {
    position: absolute;
    width: 1px;
    height: 1px;
    overflow: hidden;
    clip-path: inset(50%);
  }

  .conversion-table tbody {
    display: grid;
    gap: 0.75rem;
  }

  .conversion-table tbody tr {
    display: grid;
    grid-template-columns: repeat(2, minmax(0, 1fr));
    gap: 1rem 0.5rem;
    padding: 0.75rem;
    border: 1px solid var(--color-border-default);
    border-radius: 0.75rem;
    background: var(--color-white);
  }

  .conversion-table td {
    min-width: 0;
    padding: 0;
  }

  .conversion-table td:nth-child(n + 3) {
    grid-column: 1 / -1;
  }

  .conversion-label {
    display: block;
    margin-bottom: 0.5rem;
    font-weight: 600;
  }

  .conversion-table td:last-child > button {
    width: 100%;
  }

  .conversion-table :deep(.ocean-currency-chip) {
    max-width: 100%;
    padding-inline: 0.5rem;
    gap: 0.375rem;
  }

  .conversion-table :deep(.ocean-currency-chip span) {
    min-width: 0;
    overflow-wrap: anywhere;
  }

  .conversion-table :deep(.ocean-currency-chip img) {
    flex-shrink: 0;
  }
}
</style>
