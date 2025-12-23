
page 52001 "Investor List"
{
    PageType = List;
    SourceTable = "Investor Aggregate";
    SourceTableTemporary = true;
    Caption = 'Investor List';
    ApplicationArea = All;
    UsageCategory = Lists; // discoverable in Tell Me

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Investor Code"; "Investor Code") { ApplicationArea = All; }
                field("Investor Name"; "Investor Name") { ApplicationArea = All; }
                field("Commitment Amount"; "Commitment Amount") { ApplicationArea = All; }
                field("Contributions"; "Contributions") { ApplicationArea = All; }
                field("Distributions"; "Distributions") { ApplicationArea = All; }
                field("Unpaid"; "Unpaid") { ApplicationArea = All; }
                field("NAV"; "NAV") { ApplicationArea = All; }
            }
        }
    }

    actions
    {
        area(navigation)
        {
            action(OpenSetup)
            {
                Caption = 'Investor Module Setup';
                ApplicationArea = All;
                RunObject = page "Investor Module Setup";
            }
        }

        area(processing)
        {
            action(RefreshData)
            {
                Caption = 'Refresh';
                Image = Refresh;
                ApplicationArea = All;
                trigger OnAction()
                var
                    CalcCU: Codeunit "Investor Calc";
                begin
                    CalcCU.BuildAggregate(Rec);
                    CurrPage.Update(false);
                end;
            }

            action(ExportToExcel)
            {
                Caption = 'Export to Excel';
                Image = Export;
                ApplicationArea = All;
                Promoted = true;
                PromotedCategory = Process;
                trigger OnAction()
                var
                    ExportCU: Codeunit "Investor Excel Export";
                    TempAggCopy: Record "Investor Aggregate" temporary;
                begin
                    TempAggCopy.Copy(Rec, false);
                    ExportCU.ExportInvestorListToExcel(TempAggCopy);
                end;
            }
        }
    }

    trigger OnOpenPage()
    var
        CalcCU: Codeunit "Investor Calc";
    begin
        CalcCU.BuildAggregate(Rec);
    end;
}
