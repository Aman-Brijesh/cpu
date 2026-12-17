@echo off
cd /d "%~dp0"

iverilog -g2012 -s cpu_tb -o sim.out ^
    rtl\cpu.sv ^
    rtl\control\control_unit.sv ^
    rtl\control\hazard_unit.sv ^
    rtl\datapath\alu.sv ^
    rtl\datapath\immediate_gen.sv ^
    rtl\datapath\pc.sv ^
    rtl\datapath\register_file.sv ^
    rtl\memory\data_memory.sv ^
    rtl\memory\instruction_memory.sv ^
    rtl\pipelined_registers\exe_mem.sv ^
    rtl\pipelined_registers\id_exe.sv ^
    rtl\pipelined_registers\if_id.sv ^
    rtl\pipelined_registers\mem_wb.sv ^
    tb\tb_cpu_core.sv

if errorlevel 1 (
    echo Compilation failed.
    pause
    exit /b 1
)

vvp sim.out
pause
