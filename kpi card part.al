
page 52004 "Investor KPIs"
{
    PageType = CardPart;
    SourceTable = "Investor KPI Buffer";
    Caption = 'Investor KPIs';
    ApplicationArea = All;

    layout
    {
        area(content)
        {
            cuegroup(InvestorKPIs)
            {
                Caption = 'Investor KPIs';

                field("Total Commitment"; "Total Commitment")
                {
                    ApplicationArea = All;
                    DrillDownPageID = "Investor List";
                }
                field("Total Contributions"; "Total Contributions")
                {
                    ApplicationArea = All;
                    DrillDownPageID = "Investor List";
                }
                field("Total Distributions"; "Total Distributions")
                {
                    ApplicationArea = All;
                    DrillDownPageID = "Investor List";
                }
                field("Total Unpaid"; "Total Unpaid")
                {
                    ApplicationArea = All;
                    DrillDownPageID = "Investor List";
                }
                field("NAV Total"; "NAV Total")
                {
                    ApplicationArea = All;
                    DrillDownPageID = "Investor List";
                }
            }
        }
    }
}

