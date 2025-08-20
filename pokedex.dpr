program pokedex;

uses
  Vcl.Forms,
  uMain in 'uMain.pas' {formMain},
  PokemonModel in 'model\entity\PokemonModel.pas',
  PokemonRepository in 'model\repository\interface\PokemonRepository.pas',
  PokemonRepositoryPokeapi in 'model\repository\implementation\PokemonRepositoryPokeapi.pas',
  PokemonController in 'controller\PokemonController.pas';

{$R *.res}

begin
  Application.Initialize;
  Application.MainFormOnTaskbar := True;
  Application.CreateForm(TformMain, formMain);
  Application.Run;
end.
