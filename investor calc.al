
codeunit 52007 "Investor Calc"
{
    procedure BuildAggregate(var TempAgg: Record "Investor Aggregate" temporary)
    var
        Setup: Record "Investor Module Setup";
        GLSetup: Record "General Ledger Setup";
        DimValue: Record "Dimension Value";
        SelectedGlobalDimNo: Integer;
        SelectedDimCode: Code[20];
        DateFrom: Date;
        DateTo: Date;
        CommitAcc: Code[20];
        ContribAcc: Code[20];
        PaidAcc: Code[20];
        DistAcc: Code[20];
        NavAcc: Code[20];

        TotCommit: Decimal;
        TotContrib: Decimal;
        TotPaid: Decimal;
        TotDist: Decimal;
        TotUnpaid: Decimal;
        TotNAV: Decimal;
    begin
        TempAgg.Reset();
        TempAgg.DeleteAll();

        if not Setup.Get('SETUP') then
            Error('No setup found. Open "Investor Module Setup" and create the setup.');

        SelectedGlobalDimNo := Setup."Global Dimension No.";
        DateFrom := Setup."Date From";
        DateTo := Setup."Date To";

        CommitAcc := Setup."Commitment Account No.";
        ContribAcc := Setup."Contributions Account No.";
        PaidAcc := Setup."Paid-In Account No.";
        DistAcc := Setup."Distribution Account No.";
        NavAcc := Setup."NAV Account No.";

        GLSetup.Get();

        case SelectedGlobalDimNo of
            1:
                SelectedDimCode := GLSetup."Global Dimension 1 Code";
            2:
                SelectedDimCode := GLSetup."Global Dimension 2 Code";
            else
                Error('Global Dimension No. must be 1 or 2.');
        end;

        if SelectedDimCode = '' then
            Error('The selected Global Dimension %1 is not configured in General Ledger Setup.', SelectedGlobalDimNo);

        DimValue.Reset();
        DimValue.SetRange("Dimension Code", SelectedDimCode);
        DimValue.SetRange(Blocked, false);

        if DimValue.FindSet() then
            repeat
                InsertInvestorLine(
                    TempAgg, DimValue, SelectedGlobalDimNo, DateFrom, DateTo,
                    CommitAcc, ContribAcc, PaidAcc, DistAcc, NavAcc,
                    TotCommit, TotContrib, TotPaid, TotDist, TotUnpaid, TotNAV);
            until DimValue.Next() = 0;

        UpdateKPIBuffer(TotCommit, TotContrib, TotDist, TotUnpaid, TotNAV);
    end;

    local procedure InsertInvestorLine(
        var TempAgg: Record "Investor Aggregate" temporary;
        DimValue: Record "Dimension Value"; GlobalDimNo: Integer; DateFrom: Date; DateTo: Date;
        CommitAcc: Code[20]; ContribAcc: Code[20]; PaidAcc: Code[20]; DistAcc: Code[20]; NavAcc: Code[20];
        var TotCommit: Decimal; var TotContrib: Decimal; var TotPaid: Decimal; var TotDist: Decimal; var TotUnpaid: Decimal; var TotNAV: Decimal)
    var
        CommitTotal: Decimal;
        ContribTotal: Decimal;
        PaidTotal: Decimal;
        DistTotal: Decimal;
        UnpaidTotal: Decimal;
        NavTotal: Decimal;
    begin
        CommitTotal := SumGLEntryFor(DimValue.Code, GlobalDimNo, DateFrom, DateTo, CommitAcc);
        ContribTotal := SumGLEntryFor(DimValue.Code, GlobalDimNo, DateFrom, DateTo, ContribAcc);
        PaidTotal := SumGLEntryFor(DimValue.Code, GlobalDimNo, DateFrom, DateTo, PaidAcc);
        DistTotal := SumGLEntryFor(DimValue.Code, GlobalDimNo, DateFrom, DateTo, DistAcc);
        UnpaidTotal := CommitTotal - PaidTotal;
        NavTotal := SumGLEntryFor(DimValue.Code, GlobalDimNo, DateFrom, DateTo, NavAcc);

        TempAgg.Init();
        TempAgg."Investor Code" := DimValue.Code;
        TempAgg."Investor Name" := DimValue.Name;
        TempAgg."Commitment Amount" := CommitTotal;
        TempAgg."Contributions" := ContribTotal;
        TempAgg."Unpaid" := UnpaidTotal;
        TempAgg."Distributions" := DistTotal;
        TempAgg."NAV" := NavTotal;
        TempAgg.Insert();

        TotCommit += CommitTotal;
        TotContrib += ContribTotal;
        TotPaid += PaidTotal;
        TotDist += DistTotal;
        TotUnpaid += UnpaidTotal;
        TotNAV += NavTotal;
    end;

    local procedure SumGLEntryFor(DimValCode: Code[20]; GlobalDimNo: Integer; DateFrom: Date; DateTo: Date; GLAccountNo: Code[20]): Decimal
    var
        GLEntry: Record "G/L Entry";
    begin
        if GLAccountNo = '' then
            exit(0);

        GLEntry.Reset();
        GLEntry.SetRange("G/L Account No.", GLAccountNo);

        if (DateFrom <> 0D) or (DateTo <> 0D) then
            GLEntry.SetRange("Posting Date", DateFrom, DateTo);

        case GlobalDimNo of
            1:
                GLEntry.SetRange("Global Dimension 1 Code", DimValCode);
            2:
                GLEntry.SetRange("Global Dimension 2 Code", DimValCode);
            else
                Error('Global Dimension No. must be 1 or 2.');
        end;

        GLEntry.CalcSums(Amount);
        exit(GLEntry.Amount);
    end;

    local procedure UpdateKPIBuffer(TotCommit: Decimal; TotContrib: Decimal; TotDist: Decimal; TotUnpaid: Decimal; TotNAV: Decimal)
    var
        KPIBuf: Record "Investor KPI Buffer";
    begin
        if not KPIBuf.Get('BUFFER') then begin
            KPIBuf.Init();
            KPIBuf."Primary Key" := 'BUFFER';
            KPIBuf.Insert();
        end;

        KPIBuf."Total Commitment" := TotCommit;
        KPIBuf."Total Contributions" := TotContrib;
        KPIBuf."Total Distributions" := TotDist;
        KPIBuf."Total Unpaid" := TotUnpaid;
        KPIBuf."NAV Total" := TotNAV;
        KPIBuf.Modify();
    end;
}
