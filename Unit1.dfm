object Form1: TForm1
  Left = 686
  Top = 386
  ActiveControl = Edit1
  Caption = 'word'#25991#26723#20869#23481#26367#25442#24037#20855
  ClientHeight = 299
  ClientWidth = 690
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  Position = poDesigned
  OnCreate = FormCreate
  DesignSize = (
    690
    299)
  PixelsPerInch = 96
  TextHeight = 13
  object Label1: TLabel
    Left = 17
    Top = 8
    Width = 108
    Height = 13
    Caption = 'word'#25991#20214#25152#22312#20301#32622#65306
  end
  object Label2: TLabel
    Left = 520
    Top = 72
    Width = 162
    Height = 41
    AutoSize = False
    Caption = 'Label2'
    WordWrap = True
  end
  object Button1: TButton
    Left = 544
    Top = 226
    Width = 105
    Height = 47
    Caption = #24320#22987#26367#25442
    TabOrder = 0
    OnClick = Button1Click
  end
  object Edit1: TEdit
    Left = 17
    Top = 27
    Width = 649
    Height = 21
    TabOrder = 1
    Text = 'Edit1'
  end
  object GroupBox1: TGroupBox
    Left = 17
    Top = 54
    Width = 249
    Height = 237
    Anchors = [akLeft, akTop, akBottom]
    Caption = #26367#25442#21069#30340#23383#31526#20018#65288#19968#34892#19968#20010#65289
    TabOrder = 2
    object Memo1: TMemo
      Left = 2
      Top = 15
      Width = 245
      Height = 220
      Align = alClient
      Color = clInfoBk
      Lines.Strings = (
        #30003#25253)
      ScrollBars = ssBoth
      TabOrder = 0
    end
  end
  object GroupBox2: TGroupBox
    Left = 272
    Top = 54
    Width = 233
    Height = 237
    Anchors = [akLeft, akTop, akBottom]
    Caption = #26367#25442#21518#30340#23383#31526#20018#65288#19968#34892#19968#20010#65289
    TabOrder = 3
    object Memo2: TMemo
      Left = 2
      Top = 15
      Width = 229
      Height = 220
      Align = alClient
      Color = clSkyBlue
      Lines.Strings = (
        #30003#22577)
      ScrollBars = ssBoth
      TabOrder = 0
    end
  end
end
