print(
    "track-phase-offset: production PHAS=36; "
    "symbols po_dest_audio_init, po_fire, po_signed, po_on_store, poff_w, "
    "po_lfo_pmtr; USB contributes ot_lfo_pmtr_dest (order 70); "
    "Detour 0x400a2e12 pad_to=10 → po_fire; after_store po_on_store (broadcast)"
)
print(
    "track-phase-offset: lea-free after MOP-61; base owns 0x4000d042; "
    "MOP-73 fire-time; MOP-74 bias probes; audible energy still open "
    "(MOP-109 fixture tip; MOP-83 gate closed)"
)
print(
    "track-phase-offset: MOP-99 — not an ev_audio_step remapper "
    "(that list is 0x400a2d6a Play Modes/SPOS); fire-time 0x400a2e12 stays; "
    "see evidence/audio-step-remapper-relation-mop99-2026-11-24.md"
)
