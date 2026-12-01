<script setup lang="ts">
import { onMounted, onBeforeUnmount, ref, watch } from "vue";
import { t as tr } from "../../../i18n";
import { useStorageStore } from "../../../stores/player-storage-store";
import StorageToolbar from "./StorageToolbar.vue";

const storage = useStorageStore();
const mobile = ref(window.matchMedia("(max-width: 1023px)").matches);
const opened = ref(false);
const dialog = ref<HTMLDialogElement | null>(null);
let media: MediaQueryList;

// Keep filter effects active while the mobile popup is closed.
watch(() => [storage.search, storage.classification, storage.category, storage.status, storage.sort, storage.pageSize], () => storage.filtersChanged(), { flush: "sync" });
watch(() => storage.classification, () => { storage.category = ""; }, { flush: "sync" });

function close() {
  dialog.value?.close();
  opened.value = false;
}

function open() {
  dialog.value?.showModal();
  opened.value = true;
}

function resize(event: MediaQueryListEvent) {
  close();
  mobile.value = event.matches;
}

onMounted(() => {
  media = window.matchMedia("(max-width: 1023px)");
  mobile.value = media.matches;
  media.addEventListener("change", resize);
});
onBeforeUnmount(() => media?.removeEventListener("change", resize));
</script>

<template>
  <div class="min-w-0 lg:sticky lg:top-0">
    <StorageToolbar v-if="!mobile" />
    <template v-else>
      <button type="button" aria-haspopup="dialog" aria-controls="storage-filters" :aria-expanded="opened"
        class="min-h-11 rounded-lg border border-border-default bg-white px-4 text-sm font-semibold text-content"
        @click="open">{{ tr('Storage.openFilters') }}</button>
      <dialog id="storage-filters" ref="dialog" aria-labelledby="storage-filters-title"
        class="storage-filters m-auto max-h-[calc(100dvh-2rem)] w-[calc(100%-2rem)] max-w-md overflow-y-auto overscroll-contain rounded-2xl border border-border-default bg-white p-0 text-content shadow-xl"
        @click.self="close" @cancel.stop @keydown.esc.stop @close="opened = false">
        <div class="player-popup-in">
          <div class="sticky top-0 z-10 flex items-center justify-between gap-3 border-b border-border-default bg-white p-3">
            <div id="storage-filters-title" class="text-lg font-bold">{{ tr('Storage.filters') }}</div>
            <button type="button" autofocus :aria-label="tr('ChangePasswordModal.dong')"
              class="flex size-11 shrink-0 items-center justify-center rounded-lg border border-border-default text-2xl" @click="close">×</button>
          </div>
          <div class="p-3"><StorageToolbar /></div>
          <div class="sticky bottom-0 border-t border-border-default bg-white p-3">
            <button type="button" class="min-h-11 w-full rounded-lg bg-accent px-4 py-2 text-sm font-bold text-white"
              @click="close">{{ tr('Storage.showResults', { count: storage.filteredItems.length }) }}</button>
          </div>
        </div>
      </dialog>
    </template>
  </div>
</template>

<style scoped>
.storage-filters::backdrop {
  background: color-mix(in srgb, var(--color-content) 60%, transparent);
  backdrop-filter: blur(4px);
}
</style>
