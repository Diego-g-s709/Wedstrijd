using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace ITC2Wedstrijd.ViewModels
{
    public partial class WedstrijdOverzichtViewModel : BaseViewModel
    {
        private PloegRepository _ploegRepository;
        private WedstrijdRepository _wedstrijdRepository;

        public WedstrijdOverzichtViewModel()
        {
            _ploegRepository = new PloegRepository();
            _wedstrijdRepository = new WedstrijdRepository();
        }

        [ObservableProperty]
        public string teamName;

        [ObservableProperty]
        public Ploeg selectedTeam;

        [ObservableProperty]
        public int gewonnen;

        [ObservableProperty]
        public int gelijk;

        [ObservableProperty]
        public int verloren;

        [ObservableProperty]
        public string errorMessage;

        [RelayCommand]
        private void SearchTeam()
        {
            ErrorMessage = string.Empty;
            SelectedTeam = null;
            Gewonnen = 0;
            Gelijk = 0;
            Verloren = 0;

            if (string.IsNullOrWhiteSpace(TeamName))
            {
                ErrorMessage = "Voer een teamnaam in.";
                return;
            }

            var ploegen = _ploegRepository.PloegOphalen();
            var team = ploegen.FirstOrDefault(p => p.Naam.Equals(TeamName, StringComparison.OrdinalIgnoreCase));

            if (team == null)
            {
                ErrorMessage = "Team niet gevonden.";
                return;
            }

            SelectedTeam = team;
            var stats = _wedstrijdRepository.GetWedstrijdStatistieken(team.Id);
            Gewonnen = stats.Gewonnen;
            Gelijk = stats.Gelijk;
            Verloren = stats.Verloren;
        }
    }
}