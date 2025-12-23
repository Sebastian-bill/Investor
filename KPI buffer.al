
table 52009 "Investor KPI Buffer"
{
    Caption = 'Investor KPI Buffer';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Primary Key"; Code[10]) { Caption = 'Primary Key'; Editable = false; }
        field(10; "Total Commitment"; Decimal) { Caption = 'Total Commitment'; }
        field(11; "Total Contributions"; Decimal) { Caption = 'Total Contributions'; }
        field(12; "Total Distributions"; Decimal) { Caption = 'Total Distributions'; }
        field(13; "Total Unpaid"; Decimal) { Caption = 'Total Unpaid'; }
        field(14; "NAV Total"; Decimal) { Caption = 'NAV Total'; }
    }

    keys
    {
        key(PK; "Primary Key") { Clustered = true; }
    }

    trigger OnInsert()
    begin
        if "Primary Key" = '' then
            "Primary Key" := 'BUFFER';
    end;

    trigger OnModify()
    begin
        if "Primary Key" = '' then
            "Primary Key" := 'BUFFER';
    end;
}
