 

 

 

 


# Agilex 7 R-Tile AVST PCIe Configuration Intercept Interface (CII) example design

## About This Document

This document provides information about the R-Tile AVST PCIe CII interface behavior with an example CII RTL module, and describes the steps to run the example design on Agilex 7 I-Series FPGA Development Kit and view the result. 

Starting with 25.3.1release , the example design supports:
   * Simulation using VCS and Avery BFM
   * Debug Toolkit

### Intended Audience

This document is intended for FPGA and system developers to use as a guide for evaluating the R-Tile AVST PCIe IP and CII interface on Agilex 7 I-Series FPGA Development Kit board (Ordering Code: DK-DEV-AGI027-RA, Production Kit)
### Terms and Acronyms
| Terms | Description |
| :---- | :---------- |
| AVST	| Avalon Streaming |
|  CfgWr   | Configuration Write request. A type of PCIe Transaction Layer Packet (TLP) that the host system generates to write data into the configuration space registers of a PCIe device. |
| CfgRd | Configuration Read request. A type of PCIe TLP that the host system generates to read data from the configuration space registers of a PCIe device. |
| CfgRd Completion | Configuration Read Completion. A type of PCIe TLP that the PCIe device generates in response to a Configuration Read (CfgRd) request from the host. It contains the requested data from the device's configuration space registers. |
| Configuration Space Header | The first 64 bytes of a Function's Configuration Space (Offset 00h - 3Fh). Capabilities Pointer register (Offset 34h) gives location of first register block in the linked list of Capability Structures in PCI-Compatible Configuration Space. |
| Linked list of Capabilities | PCIe Configuration Space Capabilities are linked together as a linked list. This is referred to as a capability chain in this document|
| PCI-Compatible Configuration Space | The first 256 bytes of a Function's Configuration Space (Offset 00h ~ FFh). PCI-Compatible Capability registers are located in this space. E.g., Power Management (ID: 01h), Vital Product Data (ID: 03h), PCI Express (ID: 10h) |
| PCI Express Extended Configuration Space | Configuration Space at offset 256 or greater (Offset 100h ~ FFFh). PCI Express Extended Capability registers are located in this space. E.g., Advance Error Reporting (AER) Capability (ID: 001h). |
| VPD | Vital Product Data Capability register. Includes information that uniquely identifies hardware and , potentially, software elements of a system. |

### Related Information
* [FPGA R-Tile Avalon ® Streaming (Avalon-ST) IP for PCI Express User Guide](https://docs.altera.com/r/docs/683501/current)

* [FPGA R-Tile Avalon ® Streaming (Avalon-ST) IP for PCI Express Design Example User Guide](https://docs.altera.com/r/docs/683544/current)

* [Agilex ® 7 FPGA I-Series Development Kit (2x R-Tiles + 1x F-Tile)](https://www.altera.com/products/devkit/po-3012/agilex-7-fpga-i-series-development-kit-2x-r-tile-and-1x-f-tile)
* [Quartus Prime Pro Signal Tap Logic Analyzer Tool](https://docs.altera.com/r/docs/683819/25.3/quartus-prime-pro-edition-user-guide-debug-tools/answers-to-top-faqs)

## Overview

Agilex 7 R-Tile AVST PCIe CII interface allows the application logic to detect the occurrence of a Configuration (CFG) request from the host and modify its behavior. The application logic can use the CII to :

* Delay the processing of a CFG request by the controller. This allows the application to perform any housekeeping task first.
* Overwrite the data payload of a CfgWr request.
* Overwrite the data payload of a CfgRd Completion.

This example design demonstrates the following CII use cases:

* Insert a VPD capability (offset: 0x60) to the PIO example design capability list.
* Override Command register (offset: 0x4) to set the Memory Space Enable and Bus Master Enable bits
* Override Class Code and Revision ID registers (offset: 0x8)

Below is the block diagram.

![image](image/CII_example_design_block_diagram_v3.png)



### DUT Interface / Signal Description

The following tables describe the **dut** interface/signals. 

#### Clocks
| Interface / Signal | Description |
|:-------------------------|:-----------------|
|refclk0, refclk1| 100MHz reference clocks for the PCIe IP core. |
|coreclkout_hip| This clock drives the IP core data link / transaction layers and application layer. |
|slow_clk| Clock for sideband interface (e.g., CII). Divide-by-2 or divide-by-4 clock derived from coreclkout_hip. |

For more info, refer to the IP User Guide:
[Clocks](https://docs.altera.com/r/docs/683501/26.1/r-tile-avalon-streaming-ip-for-pci-express-user-guide/clocks)

#### Resets
| Interface / Signal | Description |
|:-------------------------|:-----------------|
|pin_perst_n| Active low PCIe reset from the board (PERST#). |
|p0_reset_status_n| Active low reset status synchronized to coreclkout_hip. |
|p0_slow_reset_status_n| Active low reset status synchronized to slow_clk. |
|ninit_done| Active low signal indicating the FPGA device has been configured and is in normal operating mode. |
#### CII Interface
| Interface / Signal | Description |
|:-----|:-----------------|
|p0_cii| Configuration Intercept Interface. |

For more info, refer to the IP User Guide:
[CII Interface](https://docs.altera.com/r/docs/683501/26.1/r-tile-avalon-streaming-ip-for-pci-express-user-guide/configuration-intercept-interface)

#### Avalon Streaming TX Interface

| Interface / Signal | Description |
|:---------------|:-----------------|
|p0_tx_st*| Avalon Streaming TX Interface and TX Flow Control Interface. |

For more info, refer to the IP User Guide:
[Streaming TX Interface](https://docs.altera.com/r/docs/683501/26.1/r-tile-avalon-streaming-ip-for-pci-express-user-guide/avalon-streaming-rx-interface)
[Streaming TX Flow Control Interface](https://docs.altera.com/r/docs/683501/26.1/r-tile-avalon-streaming-ip-for-pci-express-user-guide/tx-flow-control-interface)

#### Avalon Streaming RX Interface
| Interface / Signal | Description |
|:---------------|:-----------------|
|p0_rx_st*| Avalon Streaming RX Interface and RX Flow Control Interface. |

For more info, refer to the IP User Guide:
[Streaming RX Interface](https://docs.altera.com/r/docs/683501/26.1/r-tile-avalon-streaming-ip-for-pci-express-user-guide/avalon-streaming-rx-interface)
[Streaming RX Flow Control Interface](https://docs.altera.com/r/docs/683501/26.1/r-tile-avalon-streaming-ip-for-pci-express-user-guide/rx-flow-control-interface)

#### Serial Data Interface
| Interface / Signal | Description |
|:---------------|:-----------------|
|hip_serial| Hard IP transmit and receive serial data interface. |

For more info, refer to the IP User Guide:
[Serial Data Interafce](https://docs.altera.com/r/docs/683501/26.1/r-tile-avalon-streaming-ip-for-pci-express-user-guide/serial-data-interface)



## Description

Below is the example design PCI Capability chain before inserting the VPD. 

![image](image/PCIe_IP_example_design_capability_chain.png)

In order to add the VPD Capability register shown below:

![image](image/VPD_capability_structure.png)



1. After reset, the CII module asserts cii_halt to 1, which forces the PCIe IP to intercept the CFG requests

2. The PCIe IP intercepts the CFG requests and asserts cii_req =1

3. On CFG request (cii_req = 1), the CII module deasserts cii_halt for 1 clock cycle, allowing the request to be completed. 

   With the cii_halt deasserted (cii_halt = 0), the CII module monitors the config register address on cii_addr[9:0] and overrides the data cii_override_din[31:0] as follows:
   * cii_addr = **0x00d** (Byte Offset 0x34, Capability Pointer); cii_override_din = **0x0060** (Byte offset for start of the Capability register chain)
   * cii_addr = **0x018** (Byte Offset 0x60, start of the Capability register chain); cii_override_din = **0x4003** (0x40 - Next Capability Offset, 0x03 - Capability ID for VPD)

In addition, the CII module intercepts the following CFG requests:

   * cii_addr = **0x001** (Byte Offset 0x4, Command Register); cii_override_din = **0x00100106** (Command Register bit[1] - Memory Space Enable, bit[2] - Bus Master Enable)
   * cii_addr = **0x002** (Byte offset 0x8, {Class Code, Revision ID} register ); cii_override_din = **0xcafe0002** (0xca: Base Class, 0xfe: Sub-class, 0x00: Programming Interface, 0x02: Revision ID)

For details, refer to the rtl/cii.v. 

Below is the PCIe IP example design PCI Capability register chain with the VPD.

![image](image/PCIe_IP_example_design_capability_chain_with_VPD.png)

## PCIe IP CII Parameter Setting
1. Check Enable Configuration Interface Intercept option
![image](image/Enable_Configuration_Intercept_Interface.png)

2. Set CII Range 0 Parameters
   * Enable Range 0 CII: 1
   * Range 0 Start Address: 0x00000000
   * Range 0 Address Size: 0x00000fff![image](image/Enable_CII_Range_0_4K.png)

## Project Details
- **Family**: Agilex 7
- **Quartus Version**: Quartus Prime Pro Software v. 25.3.1
- **Development Kit**: Agilex 7 FPGA I-Series Development Kit, Ordering Code: DK-DEV-AGI027-RA (Production Kit)
- **Device Part**: AGIB027R29A1E1VB

## Getting Started
### Required Components for Hardware Testing
- FPGA Board.
  * Agilex™ 7 FPGA I-Series Development Kit, DK-DEV-AGI027-RA (Production Kit)
- Tools and software
  * Quartus ®Prime Pro Software
- Pre-compiled bitstream with Signal Tap
  * pcie_ed.sof
  * stp1.stp


Below are the steps to compile the example design, test on hardware and view the result. 

### Compilation Steps
1. Open the Quartus project file (.qpf) in Quartus ®Prime Pro Software
   Click File > Open Project, and select pcie_ed.qpf. 
2. Click Processing > Start Compilation 
### Hardware Testing Steps
Use the following steps to run the example design on Agilex 7 FPGA I-Seris Development Kit. 

1. Install Agilex 7 FPGA I-Series Development Kit on a Linux host x16 slot

2. Connect the micro-USB programming cable to J8. See below for J8 location. 

   [Board Overview](https://docs.altera.com/r/docs/683288/current/agilextm-7-fpga-i-series-development-kit-user-guide/board-overview)

3. Apply power to the Development Kit. See below for details. 

   [Applying Power to the Development Board](https://docs.altera.com/r/docs/683288/current/agilextm-7-fpga-i-series-development-kit-user-guide/applying-power-to-the-development-board)

4. Download the bitstream (**pcie_ed.sof**). See below for details.

   [FPGA Configuration](https://docs.altera.com/r/docs/683288/current/agilextm-7-fpga-i-series-development-kit-user-guide/fpga-configuration)

5. Reboot the host machine

6. On the host machine, run lspci command: **sudo lspci -d 1172: -v**

### Viewing Results

#### Enumeration without CII Exmple Design
![image](image/PCIe_IP_example_design_capabilities.png)
#### Enumeration with CII Example Design
 1. Updated Class Code, Revision ID and new Vital Product Data capability

![image](image/PCIe_IP_example_design_capabilities_with_VPD.png)

   * DTK showing Base Class Code, Sub-Class Code, Programming Interface and Revision ID
       * Note: Actual config space register bits are not updated as they are Read-Only. 
       ![image](image/DTK_Class_Code_Revision_ID.png)

 2. Updated Command register bits: Memory Space Enable (MSE) and Bus Master Enable (BME) bits

![image](image/PCIe_IP_example_design_enable_MSE_BME.png)

   * DTK showing Memory Space Enable and Bus Master Enable status (Enabled)
![image](image/DTK_enable_MSE_BME.png)

#### Signal Tap Logic Analyzer Capture
If you want to observe the CII interface signals in Signal Tap, use the Signal Tap Logic Analyzer file (stp1.stp) provided in the project. Below is the screenshot of the Signal Tap capture. 

![image](image/stp.png)

##### Config Read (offset 0x8)

![image](image/config_read_0x8.png)

##### Config Write (offset 0x4)

![image](image/config_write_0x4.png)

## Simulating the Example Design
Starting with 25.3.1 release, the example design supports simulation using VCS and Avery BFM testbenches.  Below are the VCS and Avery BFM versions used for internal testing:

   * VCS: X-2025.06-SP1-1
   * Avery BFM: apciexactor-2024.3

Note: Contact the tool vendors in case you need to obtain the software and license.

### Simulation using Avery BFM

   * To run simulation:
     1. Navigate to 'sim/pcie_ed_sim/sim/synopsys/vcs' directory.
     
     2. Run './run_vcs_avery.sh' script.
     
     3. Open the 'simulation.log' file and check if the simulation passed. For example:
     
        AVY_INF: apci_test_log@59337.844ns: ----   End testing of test_body (rc): Passed ---- 
        AVY_INF: apci_test_log@59337.845ns: Test passed
        AVY_INF: apci_test_log@59337.845ns: ___________________ End of mem_tr_test ___________________
     
     4. Check Avery BFM tracker files for debug information.
     
         * Transaction Layer tracker file: tracker_tl_rc.txt
         * Data Link Layer tracker file: tracker_dll_rc.txt
         * Physical Layer tracker file: tracker_pl_rc.txt
     
     