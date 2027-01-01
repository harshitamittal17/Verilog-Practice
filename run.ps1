iverilog -o simulation.out or_gate.v or_gate_tb.v

if ($LASTEXITCODE -eq 0) {
    vvp simulation.out
}