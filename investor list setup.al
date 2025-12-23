
table 52005 "Investor Module Setup"
{
    Caption = 'Investor Module Setup';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Primary Key"; Code[10])
        {
            Caption = 'Primary Key';
            Editable = false;
        }
        field(2; "Global Dimension No."; Integer)
        {
            Caption = 'Global Dimension No.';
            MinValue = 1;
            MaxValue = 2;
            InitValue = 2; // Default to Global Dimension 2
        }
        field(3; "Date From"; Date)
        {
            Caption = 'Date From';
        }
        field(4; "Date To"; Date)
        {
            Caption = 'Date To';
        }

        field(10; "Commitment Account No."; Code[20])
        {
            Caption = 'Commitment Account No.';
            TableRelation = "G/L Account"."No.";
        }
        field(11; "Contributions Account No."; Code[20])
        {
            Caption = 'Contributions Account No.';
            TableRelation = "G/L Account"."No.";
        }
        field(12; "Paid-In Account No."; Code[20])
        {
            Caption = 'Paid-In Account No.';
            TableRelation = "G/L Account"."No.";
        }
        field(13; "NAV Account No."; Code[20])
        {
            Caption = 'NAV Account No.';
            TableRelation = "G/L Account"."No.";
        }
        field(14; "Distribution Account No."; Code[20])
        {
            Caption = 'Distribution Account No.';
            TableRelation = "G/L Account"."No.";
        }
    }

    keys
    {
        key(PK; "Primary Key") { Clustered = true; }
    }

    trigger OnInsert()
    begin
        if "Primary Key" = '' then
            "Primary Key" := 'SETUP';
    end;

    trigger OnModify()
    begin
        if "Primary Key" = '' then
            "Primary Key" := 'SETUP';
    end;
}
