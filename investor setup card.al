
page 52006 "Investor Module Setup"
{
    PageType = Card;
    SourceTable = "Investor Module Setup";
    Caption = 'Investor Module Setup';
    ApplicationArea = All;
    UsageCategory = Administration;

    layout
    {
        area(content)
        {
            group(General)
            {
                Caption = 'General';
                field("Global Dimension No."; "Global Dimension No.") { ApplicationArea = All; }
                field("Date From"; "Date From") { ApplicationArea = All; }
                field("Date To"; "Date To") { ApplicationArea = All; }
            }
            group("G/L Account Mapping")
            {
                Caption = 'G/L Account Mapping';
                field("Commitment Account No."; "Commitment Account No.") { ApplicationArea = All; }
                field("Contributions Account No."; "Contributions Account No.") { ApplicationArea = All; }
                field("Distribution Account No."; "Distribution Account No.") { ApplicationArea = All; }
                field("Paid-In Account No."; "Paid-In Account No.") { ApplicationArea = All; }
                field("NAV Account No."; "NAV Account No.") { ApplicationArea = All; }
            }
        }
    }

    actions
    {
        area(processing)
        {
            action(CreateOrOpenSetup)
            {
                Caption = 'Create or Open Setup';
                ApplicationArea = All;
                trigger OnAction()
                var
                    Setup: Record "Investor Module Setup";
                begin
                    if not Setup.Get('SETUP') then begin
                        Setup.Init();
                        Setup."Primary Key" := 'SETUP';
                        Setup.Insert(true);
                        Message('Setup record created.');
                    end else
                        Rec := Setup;
                end;
            }
        }
    }

    trigger OnOpenPage()
    var
        Setup: Record "Investor Module Setup";
    begin
        if Setup.Get('SETUP') then
            Rec := Setup;
    end;
}

