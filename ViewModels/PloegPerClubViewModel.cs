using CommunityToolkit.Mvvm.ComponentModel;
using CommunityToolkit.Mvvm.Input;
using ITC2Wedstrijd.Models;
using System.Collections.ObjectModel;
using System.Linq;

namespace ITC2Wedstrijd.ViewModels
{
    public partial class PloegPerClubViewModel : BaseViewModel
    {
        private readonly IPloegRepository _ploegRepository;

        [ObservableProperty]
        private ObservableCollection<ClubGroep> _clubGroepen;

        public PloegPerClubViewModel(IPloegRepository ploegRepository)
        {
            _ploegRepository = ploegRepository;
            Title = "Overzicht Ploegen per club";
            LaadPloegenPerClub();
        }

        private void LaadPloegenPerClub()
        {
            var ploegen = _ploegRepository.PloegOphalen();

            // Groepeer ploegen per clubnaam
            var gegroepeerdePloegen = ploegen
                .GroupBy(p => p.Club.Naam)
                .Select(groep => new ClubGroep(groep.Key, groep))
                .OrderBy(cg => cg.ClubNaam);

            ClubGroepen = new ObservableCollection<ClubGroep>(gegroepeerdePloegen);
        }

        [RelayCommand]
        public void Vernieuwen()
        {
            LaadPloegenPerClub();
        }
    }
}