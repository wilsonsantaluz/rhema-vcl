object GalleryForm: TGalleryForm
  Caption = 'Rhema VCL - Interactive Gallery'
  ClientWidth = 1280
  ClientHeight = 800
  Position = poScreenCenter
  OnCreate = FormCreate
  OnDestroy = FormDestroy
  Font.Name = 'Segoe UI'
  Font.Height = -13
  Constraints.MinWidth = 1100
  Constraints.MinHeight = 720
object Sidebar: TRhemCard
  Align = alLeft
  Width = 190
  Height = 800
  Title = 'Rhema VCL'
  Description = 'Component gallery'
  Variant = cvPage
object OverviewButton: TRhemButton
  Left = 16
  Top = 110
  Width = 158
  Height = 36
  Caption = 'Components'
  Kind = bkPrimary
  IconName = 'layers'
  OnClick = NavigateClick
end
object GridButton: TRhemButton
  Left = 16
  Top = 156
  Width = 158
  Height = 36
  Caption = 'DataGrid'
  Kind = bkGhost
  IconName = 'columns'
  OnClick = NavigateClick
end
object ThemeCombo: TComboBox
  Left = 16
  Top = 240
  Width = 158
  Height = 25
  Style = csDropDownList
  OnChange = ThemeChanged
  Items.Strings = (
    'VCL Style'
    'Light'
    'Dark')
end
object PaletteCombo: TComboBox
  Left = 16
  Top = 280
  Width = 158
  Height = 25
  Style = csDropDownList
  OnChange = ThemeChanged
  Items.Strings = (
    'Rhema Teal'
    'Sage Green'
    'Ocean Blue'
    'Graphite'
    'Burgundy'
    'Neutral')
end
object ServerCheck: TCheckBox
  Left = 16
  Top = 330
  Width = 166
  Height = 25
  Caption = 'Simulated server'
  OnClick = ServerClick
end
object ReloadButton: TRhemButton
  Left = 16
  Top = 390
  Width = 158
  Height = 36
  Caption = 'Reload'
  Kind = bkSecondary
  IconName = 'refresh'
  OnClick = ReloadClick
end
object EmptyButton: TRhemButton
  Left = 16
  Top = 444
  Width = 158
  Height = 36
  Caption = 'Empty state'
  Kind = bkGhost
  IconName = ''
  OnClick = StateClick
end
object LoadingButton: TRhemButton
  Left = 16
  Top = 490
  Width = 158
  Height = 36
  Caption = 'Loading state'
  Kind = bkGhost
  IconName = ''
  OnClick = StateClick
end
object ErrorButton: TRhemButton
  Left = 16
  Top = 536
  Width = 158
  Height = 36
  Caption = 'Error state'
  Kind = bkDanger
  IconName = ''
  OnClick = StateClick
end
end
object Page: TRhemCard
  Align = alClient
  Width = 1090
  Height = 800
  Title = 'Explore Rhema VCL'
  Description = 'Designer controls, semantic themes and fictional data'
  Variant = cvPage
object Preview: TRhemCard
  Left = 18
  Top = 94
  Width = 1040
  Height = 180
  Title = 'Components'
  Anchors = [akLeft, akTop, akRight]
object Field: TRhemFormField
  Left = 18
  Top = 60
  Width = 250
  Height = 90
  Caption = 'Example field'
  Description = 'Edit this form in the VCL Designer'
object NameEdit: TEdit
  Left = 8
  Top = 28
  Width = 230
  Height = 25
  Text = 'Fictional item'
end
end
object Badge: TRhemStatusIndicator
  AutoSize = False
  Left = 290
  Top = 70
  Width = 120
  Height = 25
  Caption = 'Ready'
  Tone = rtSuccess
end
object DialogButton: TRhemButton
  Left = 290
  Top = 112
  Width = 150
  Height = 36
  Caption = 'Open dialog'
  Kind = bkPrimary
  IconName = 'image'
  OnClick = DialogClick
end
object Picker: TRhemImagePicker
  Left = 600
  Top = 48
  Width = 410
  Height = 120
  Anchors = [akTop, akRight]
end
end
object Search: TRhemSearchBox
  Left = 18
  Top = 294
  Width = 300
  Height = 36
  TextHint = 'Search fictional items'
end
object StatusTabs: TRhemTabBar
  Left = 330
  Top = 294
  Width = 300
  Height = 36
  Style = tsSegmented
  Tabs.Strings = (
    'All'
    'Active'
    'Inactive')
end
object FilterButton: TRhemButton
  Left = 650
  Top = 294
  Width = 120
  Height = 36
  Caption = 'Filters'
  Kind = bkSecondary
  IconName = 'filter'
  OnClick = FilterClick
end
object ExportButton: TRhemButton
  Left = 785
  Top = 294
  Width = 150
  Height = 36
  Caption = 'Export CSV'
  Kind = bkPrimary
  IconName = 'download'
  OnClick = ExportClick
end
object Pager: TRhemPagination
  Left = 18
  Top = 736
  Width = 1040
  Height = 48
  PageSize = 10
  Anchors = [akLeft, akRight, akBottom]
end
object Grid: TRhemDataGrid
  Left = 18
  Top = 350
  Width = 1040
  Height = 372
  SearchBox = Search
  StatusTabs = StatusTabs
  Pagination = Pager
  MultiSelect = True
  Anchors = [akLeft, akTop, akRight, akBottom]
  Header.AutoSizeIndex = 1
  Header.Columns = <
    item
      Text = ''
      FieldName = ''
      Kind = ckSelect
      Width = 40
    end
    item
      Text = 'Item'
      FieldName = 'name'
      Kind = ckTwoLine
      Width = 250
      SecondaryField = 'code'
    end
    item
      Text = 'Quantity'
      FieldName = 'quantity'
      Kind = ckNumber
      Width = 100
    end
    item
      Text = 'Amount'
      FieldName = 'amount'
      Kind = ckMoney
      Width = 120
    end
    item
      Text = 'Updated'
      FieldName = 'updated'
      Kind = ckDate
      Width = 140
    end
    item
      Text = 'Status'
      FieldName = 'active'
      Kind = ckStatus
      Width = 120
    end>
end
end
end
