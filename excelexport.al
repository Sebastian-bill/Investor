
codeunit 52012 "Investor Excel Export"
{
    procedure ExportInvestorListToExcel(var TempAgg: Record "Investor Aggregate" temporary)
    var
        ExcelBuf: Record "Excel Buffer" temporary;
        SheetName: Label 'Investor List';
        HeaderTxt: Label 'Investor Aggregates';
        FileNameTxt: Text;
    begin
        // Initialize buffer
        ExcelBuf.Reset();
        ExcelBuf.DeleteAll();

        // Header
        ExcelBuf.NewRow();
        ExcelBuf.AddColumn('Investor Code', true, '', true, false, false, '', ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn('Investor Name', true, '', true, false, false, '', ExcelBuf."Cell Type"::Text);
        ExcelBuf.AddColumn('Commitment Amount', true, '', true, false, false, '0.00', ExcelBuf."Cell Type"::Number);
        ExcelBuf.AddColumn('Contributions', true, '', true, false, false, '0.00', ExcelBuf."Cell Type"::Number);
        ExcelBuf.AddColumn('Distributions', true, '', true, false, false, '0.00', ExcelBuf."Cell Type"::Number);
        ExcelBuf.AddColumn('Unpaid', true, '', true, false, false, '0.00', ExcelBuf."Cell Type"::Number);
        ExcelBuf.AddColumn('NAV', true, '', true, false, false, '0.00', ExcelBuf."Cell Type"::Number);

        // Rows
        TempAgg.Reset();
        if TempAgg.FindSet() then
            repeat
                ExcelBuf.NewRow();
                ExcelBuf.AddColumn(TempAgg."Investor Code", false, '', false, false, false, '', ExcelBuf."Cell Type"::Text);
                ExcelBuf.AddColumn(TempAgg."Investor Name", false, '', false, false, false, '', ExcelBuf."Cell Type"::Text);
                ExcelBuf.AddColumn(TempAgg."Commitment Amount", false, '', false, false, false, '0.00', ExcelBuf."Cell Type"::Number);
                ExcelBuf.AddColumn(TempAgg."Contributions", false, '', false, false, false, '0.00', ExcelBuf."Cell Type"::Number);
                ExcelBuf.AddColumn(TempAgg."Distributions", false, '', false, false, false, '0.00', ExcelBuf."Cell Type"::Number);
                ExcelBuf.AddColumn(TempAgg."Unpaid", false, '', false, false, false, '0.00', ExcelBuf."Cell Type"::Number);
                ExcelBuf.AddColumn(TempAgg."NAV", false, '', false, false, false, '0.00', ExcelBuf."Cell Type"::Number);
            until TempAgg.Next() = 0;

        // Create workbook and download to user (SaaS-safe)
        ExcelBuf.CreateNewBook(SheetName);
        ExcelBuf.WriteSheet(HeaderTxt, CompanyName(), UserId());
        ExcelBuf.CloseBook();

        FileNameTxt := StrSubstNo('Investor_List_%1.xlsx', CurrentDateTime());
        ExcelBuf.SetFriendlyFilename(FileNameTxt);
        ExcelBuf.OpenExcel(); // triggers browser download on SaaS
    end;
}
