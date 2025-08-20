unit PokemonRepository;

interface

uses PokemonModel;

type IPokemonRepository = interface
    function GetPokemonByName(aName: String; aShiny: Boolean): TPokemonModel;
end;

implementation

end.
