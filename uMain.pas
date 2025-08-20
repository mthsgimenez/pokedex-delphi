unit uMain;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, PokemonRepositoryPokeapi, PokemonModel,
  Vcl.ExtCtrls, System.Net.HttpClient;

type
  TformMain = class(TForm)
    buttonSearch: TButton;
    listResult: TListBox;
    editPokemon: TEdit;
    imagePokemon: TImage;
    checkShiny: TCheckBox;
    procedure buttonSearchClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  formMain: TformMain;

implementation

{$R *.dfm}

// Separar tudo em controller/service/repository
procedure TformMain.buttonSearchClick(Sender: TObject);
var
  name: String;
  pokemon: TPokemonModel;
  pokemonRepository: TPokemonRepositoryPokeapi;
  httpClient: THTTPClient;
  stream: TMemoryStream;
  shiny: Boolean;
begin
  httpClient := THTTPClient.Create;
  name := editPokemon.Text;
  stream := TMemoryStream.Create;
  shiny := checkShiny.Checked;

  if Trim(name) = '' then raise Exception.Create('Nome não pode ser vazio');

  pokemonRepository := TPokemonRepositoryPokeapi.Create;
  try
    pokemon := pokemonRepository.GetPokemonByName(name, shiny);

    listResult.AddItem(pokemon.name + ' - ' + pokemon.id.ToString, nil);
    for var t in pokemon.types do begin
      listResult.AddItem(t, nil);
    end;

    httpClient.Get(pokemon.imageUrl, stream);
    stream.Position := 0;
    imagePokemon.Picture.LoadFromStream(stream);

  finally
    httpClient.Free;
    pokemonRepository.Free;
  end;
end;

end.
