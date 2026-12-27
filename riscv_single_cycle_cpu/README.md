# 32-Bit RISC-V (RV32I) Tek Çevrimli İşlemci Tasarımı ve Simülasyonu

## EDA Playground Paylaşım Bağlantısı (Share Link)
- **EDA Playground Linki:** `<EDA_PLAYGROUND_SHARE_LINKINIZI_BURAYA_EKLEYIN>`

## Proje Dosyaları
- `design.sv`: 7 alt modül (`program_counter`, `instruction_memory`, `register_file`, `imm_gen`, `control_unit`, `alu_32bit`, `data_memory`) ve üst modül (`riscv_single_cycle`).
- `testbench.sv`: Saat/reset üretimi, EPWave için VCD dökümü (`dump.vcd`) ve `program.mem` doğrulama kontrolleri.
- `program.mem`: 9 satırlık RV32I hex makine kodu doğrulama programı.

## Desteklenen Komutlar
- `add`, `sub`, `and`, `or` (R-Tipi)
- `addi`, `lw` (I-Tipi)
- `sw` (S-Tipi)
- `beq` (B-Tipi)
