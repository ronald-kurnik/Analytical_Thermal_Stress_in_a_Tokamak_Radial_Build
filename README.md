# Analytical Thermal Stress in a Tokamak Radial Build

Fully-constrained thermal stress estimate derived from the radial temperature profile.

## Formula
For a fully constrained layer (plane strain):  
σ = E * α * ΔT / (1 - ν)

where  
- E = Young’s modulus  
- α = coefficient of thermal expansion  
- ΔT = T - T_reference  
- ν = Poisson’s ratio  

Positive σ = tension (hot material prevented from expanding).

## Material Properties (representative)
| Layer          | E (GPa) | α (10^-6 /K) | ν   | T_ref (K) |
|----------------|---------|--------------|-----|-----------|
| First wall     | 200     | 12           | 0.30| 300       |
| Blanket        | 150     | 12           | 0.30| 300       |
| Shield         | 180     | 11           | 0.30| 300       |
| Intercept      | 70      | 17           | 0.33| 300       |
| Magnet case    | 200     | 12           | 0.30| 300       |

## Results
Peak stresses of several hundred MPa to >1 GPa appear in the first wall under the constrained assumption. Real stresses are lower because the structure can expand, but the ranking of critical locations remains valid.

![Analytical_Thermal_Stress_in_a_Tokamak_Radial_Build](Analytical_Thermal_Stress_in_a_Tokamak_Radial_Build.png)


## Structural Implications
Stresses of this magnitude exceed typical yield strengths of structural steels at operating temperature. Design responses include:
- reduced temperature gradients (better cooling, higher-k materials),
- lower constraint (compliant layers, sliding joints),
- fatigue and creep qualification.

## Relation to von Mises Stress
The value above is a uniaxial/plane-strain thermal stress. In a full finite-element model the complete stress tensor (thermal + pressure + electromagnetic) is formed and the von Mises equivalent stress is compared to material allowables.

## Chemical Engineering Connection
The same temperature field drives tritium diffusion and corrosion kinetics — both are natural extensions for a transport-phenomena background.
