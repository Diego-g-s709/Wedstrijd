using System.Collections.ObjectModel;
using ITC2Wedstrijd.ViewModels;
using ITC2Wedstrijd.Models;
using ITC2Wedstrijd.Data;
using System.Windows.Input;
using System.ComponentModel;

namespace ITC2Wedstrijd.ViewModels
{
    public partial class SpelersPerPloegViewModel : BaseViewModel
    {
        private readonly PloegRepository _ploegRepository;
        private readonly SpelerPloegRepository _spelerPloegRepository;
        private ObservableCollection<PloegMetSpelerViewModel> _ploegenMetSpelers;

        public ObservableCollection<PloegMetSpelerViewModel> PloegenMetSpelers
        {
            get => _ploegenMetSpelers;
            set
            {
                _ploegenMetSpelers = value;
                OnPropertyChanged(nameof(PloegenMetSpelers));
            }
        }

        public SpelersPerPloegViewModel(PloegRepository ploegRepository, SpelerPloegRepository spelerPloegRepository)
        {
            _ploegRepository = ploegRepository;
            _spelerPloegRepository = spelerPloegRepository;
            PloegenMetSpelers = new ObservableCollection<PloegMetSpelerViewModel>();
            LoadData();
        }

        private async void LoadData()
        {
            var ploegen = _ploegRepository.PloegOphalen().ToList();
            foreach (var ploeg in ploegen)
            {
                var spelers = _spelerPloegRepository.SpelerInPloegOphalen(ploeg).ToList();
                var viewModel = new PloegMetSpelerViewModel
                {
                    Ploeg = ploeg,
                    Spelers = spelers
                };
                PloegenMetSpelers.Add(viewModel);
            }
        }
    }
}