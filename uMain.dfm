object formMain: TformMain
  Left = 0
  Top = 0
  Caption = 'formMain'
  ClientHeight = 441
  ClientWidth = 624
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  TextHeight = 15
  object imagePokemon: TImage
    Left = 24
    Top = 136
    Width = 105
    Height = 105
  end
  object buttonSearch: TButton
    Left = 24
    Top = 72
    Width = 75
    Height = 25
    Caption = 'Pesquisar'
    TabOrder = 0
    OnClick = buttonSearchClick
  end
  object listResult: TListBox
    Left = 264
    Top = 48
    Width = 289
    Height = 177
    ItemHeight = 15
    TabOrder = 1
  end
  object editPokemon: TEdit
    Left = 24
    Top = 32
    Width = 121
    Height = 23
    TabOrder = 2
    TextHint = 'Ditto'
  end
  object checkShiny: TCheckBox
    Left = 151
    Top = 35
    Width = 97
    Height = 17
    Caption = 'checkShiny'
    TabOrder = 3
  end
end
