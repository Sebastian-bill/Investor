
pageextension 52010 "Investor RoleCenter Ext" extends "Business Manager Role Center"
{
    layout
    {
        addlast(RoleCenter)
        {
            part(InvestorKPIsPart; "Investor KPIs")
            {
                ApplicationArea = All;
            }
        }
    }

    actions
    {
        addlast(Navigation)
        {
            group(Investors)
            {
                Caption = 'Investors';
                action(OpenInvestorList)
                {
                    Caption = 'Investor List';
                    ApplicationArea = All;
                    RunObject = page "Investor List";
                }
            }
        }
    }
}
