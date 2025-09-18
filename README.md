# ASIC Physical Design of a 32-bit ALU using OpenLane (Sky130)

This repository contains the **RTL-to-GDSII flow** of a 32-bit ALU implemented using the **OpenLane ASIC Physical Design flow** on the **SkyWater SKY130 PDK**.

The design starts from a SystemVerilog RTL (`alu.sv`) and is taken through the full ASIC backend flow:

- **Synthesis**
- **Floorplanning**
- **Placement**
- **Clock Tree Synthesis (CTS)**
- **Routing**
- **GDSII generation**

The final output is a **GDSII layout** that can be viewed with tools like **KLayout**.

---

## 📂 Repository Structure

```
ASIC-ALU-OpenLane/
├── designs/
│   └── ALU/                      # Design-specific configuration
│       ├── config.tcl             # OpenLane config file for ALU
│       └── src/alu.sv             # RTL source
├── runs/
│   └── RUN_2025.09.18_14.14.45/   # Example run directory (latest results)
│       └── results/
│           └── final/
│               ├── ALU.gds        # Final GDSII layout
│               ├── ALU.lef        # Layout exchange format
│               ├── ALU.def        # DEF file
│               ├── ALU.sdc        # Constraints
│               ├── ALU.spef       # Parasitics
│               ├── ALU.v          # Final netlist
│               └── reports/       # Timing, area, and power reports
└── README.md
```

---

## 🚀 How to Run the Flow

### 1. Clone OpenLane

```bash
git clone https://github.com/The-OpenROAD-Project/OpenLane.git
cd OpenLane
make
```

⚠️ **Note:** Make sure you have Docker installed and configured properly.

---

### 2. Add Your Design

Place your design under `designs/ALU/` with the following structure:

```
designs/ALU/
├── config.tcl
└── src/
    └── alu.sv
```

---

### 3. Run the Flow

From the OpenLane directory:

```bash
./flow.tcl -design ALU
```

This will automatically run the full ASIC PD flow.

To run step-by-step:

```bash
./flow.tcl -design ALU -from synthesis -to routing
```

---

### 4. View the Layout

Install **KLayout** and run:

```bash
klayout designs/ALU/runs/<latest-run>/results/final/ALU.gds
```

---

## 📊 Results

- **Final GDSII:** `ALU.gds`  
- **Standard Cell Library:** SkyWater SKY130 (HD)  
- **Clock Period:** 10 ns  
- **Target Placement Density:** 0.50  

Reports are available inside:

```
designs/ALU/runs/<latest-run>/results/final/reports/
```

---

## 📝 Notes

- Some filler/decap cells may be **blackboxed** during STA — this is expected.  
- **IR drop analysis** requires VSRC locations; by default OpenLane skips accurate values.  
- Make sure to run `make mount` inside OpenLane to setup PDK and environment before running the flow.  

---

## 🔗 References

- [OpenLane Documentation](https://github.com/The-OpenROAD-Project/OpenLane)  
- [SkyWater SKY130 PDK](https://github.com/google/skywater-pdk)  
- [KLayout](https://www.klayout.de/)  
