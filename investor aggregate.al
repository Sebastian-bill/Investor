
table 52008 "Investor Aggregate"
{
    Caption = 'Investor Aggregate';
    DataClassification = CustomerContent;
    TableType = Temporary;

    fields
    {
        field(1; "Investor Code"; Code[20]) { Caption = 'Investor Code'; }
        field(2; "Investor Name"; Text[100]) { Caption = 'Investor Name'; }

        field(10; "Commitment Amount"; Decimal) { Caption = 'Commitment Amount'; }

        // RENAMED (was Drawdown Amount)
        field(11; "Contributions"; Decimal) { Caption = 'Contributions'; }

        // RENAMED (was Paid-In Capital)
        field(12; "Unpaid"; Decimal) { Caption = 'Unpaid'; }

        field(13; "Distributions"; Decimal) { Caption = 'Distributions'; }
        field(14; "NAV"; Decimal) { Caption = 'Net Asset Value'; }
    }

    keys
    {
        key(PK; "Investor Code") { Clustered = true; }
    }
}

