report 50100 "SDH Item List Export"
{
    ApplicationArea = All;
    Caption = 'Item List Export';
    UsageCategory = ReportsAndAnalysis;
    DataAccessIntent = ReadOnly;
    DefaultRenderingLayout = BuildInItemList;
    MaximumDatasetSize = 1000;
    dataset
    {
        dataitem(Item; Item)
        {
            CalcFields = Inventory;
            column(No; "No.") { IncludeCaption = true; }
            column(Description; Description) { IncludeCaption = true; }
            column(BaseUnitofMeasure; "Base Unit of Measure") { IncludeCaption = true; }
            column(Inventory; Inventory) { IncludeCaption = true; }
        }
    }
    rendering
    {
        layout(BuildInItemList)
        {
            Caption = 'Item List';
            LayoutFile = '.\src\Layouts\ItemListLayout.xlsx';
            Type = Excel;
        }
    }
}
