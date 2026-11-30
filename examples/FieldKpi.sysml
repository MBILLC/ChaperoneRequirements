// Copyright © 2026 Model Based Innovation LLC. All rights reserved.
// A signal that is a field-solver KPI (Chaperone Planning/FIELD_SOLVER_PLAN.md): the attribute owns one usage of
// FieldKpi with every mandatory attribute bound; the optional uncertainty is an Uncertainty usage in the value's unit.
// The binding file names the external plant, `field:cantilever`; a requirement names the signal as any other.
package FieldKpiExample {
    private import ISQ::*;
    private import SI::*;
    private import ScalarValues::*;
    private import ChaperoneUnits::*;
    private import ChaperoneMetadata::*;
    private import ChaperoneRequirements::*;
    part def Cantilever {
        attribute <CL_rootStress> 'the root stress' : ISQ::PressureValue {
            @ChaperoneSignal { unit = "MPa"; }
            attribute kpi : ChaperoneRequirements::FieldKpi {
                attribute :>> quantity = "stress";
                attribute :>> region = "set: ROOT";
                attribute :>> operator = "max(von_mises)";
                attribute :>> reduction = "last";
                attribute :>> unit = "MPa";
                attribute :>> extraction = ("calculix: extractors.calculix", "code_aster: extractors.code_aster");
                attribute :>> measure = "von_mises";
                attribute :>> averaging = "nodal_averaged";
                attribute :>> singularity = "exclude_within 3 mm of CLAMP_EDGE";
            }
        }
        attribute <CL_tipDeflection> 'the tip deflection' : ISQ::LengthValue {
            @ChaperoneSignal { unit = "mm"; }
            attribute kpi : ChaperoneRequirements::FieldKpi {
                attribute :>> quantity = "displacement";
                attribute :>> region = "set: TIP";
                attribute :>> operator = "max(abs(U.z))";
                attribute :>> reduction = "last";
                attribute :>> unit = "mm";
                attribute :>> extraction = "calculix: extractors.calculix";
                attribute :>> uncertainty {
                    attribute :>> lower = 0.02[mm];
                    attribute :>> upper = 0.02[mm];
                    attribute :>> confidence = 0.95;
                    attribute :>> method = UncertaintyMethod::statedEstimate;
                }
            }
        }
    }
}
