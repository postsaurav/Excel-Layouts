pageextension 50100 "SDH Item List" extends "Item List"
{
    actions
    {
        addfirst(processing)
        {
            action(ExportToExcel)
            {
                ApplicationArea = All;
                Caption = 'Export to Excel';
                Image = ExportToExcel;
                ToolTip = 'Export the item list to an Excel file.';
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;

                trigger OnAction()
                begin
                    Report.Run(Report::"SDH Item List Export", true, false);
                end;
            }
        }
    }
}
