unit PokemonRepositoryPokeapi;

interface

uses
  PokemonModel, PokemonRepository,
  System.Net.HttpClient, System.JSON, Classes;

type TPokemonRepositoryPokeapi = class (TInterfacedObject, IPokemonRepository)
  private
    httpClient: THTTPClient;
    endpoint: String;
  public
    function GetPokemonByName(aName: String; aShiny: Boolean): TPokemonModel;
    constructor Create;
    destructor Destroy;
end;

implementation

{ TPokemonRepositoryPokeapi }

constructor TPokemonRepositoryPokeapi.Create;
begin
  inherited;
  Self.httpClient := THTTPClient.Create;
  Self.endpoint := 'https://pokeapi.co/api/v2/';
end;

destructor TPokemonRepositoryPokeapi.Destroy;
begin
  Self.httpClient.Free;
  inherited;
end;

function TPokemonRepositoryPokeapi.GetPokemonByName(
aName: String; aShiny: Boolean): TPokemonModel;
var
  json: TJSONValue;
  pokemon: TPokemonModel;
  types: TJSONArray;
begin
  try
    json := TJSONOBject.ParseJSONValue(Self.httpClient.Get(Self.endpoint + 'pokemon/' + aName).ContentAsString);

    pokemon := TPokemonModel.Create;
    pokemon.name := json.GetValue<String>('name');
    pokemon.id := json.GetValue<Integer>('id');
    pokemon.types := TStringList.Create;

    // refatorar
    if aShiny then begin
      pokemon.imageUrl := json.GetValue<TJSONValue>('sprites').GetValue<String>('front_shiny');
    end else begin
      pokemon.imageUrl := json.GetValue<TJSONValue>('sprites').GetValue<String>('front_default');
    end;

    types := json.GetValue<TJSONArray>('types');
    for var t in types do begin
      var obj := t.GetValue<TJSONValue>('type');
      pokemon.types.Add(obj.GetValue<String>('name'));
    end;

    result := pokemon;
  finally
    json.Free;
  end;
end;

end.
