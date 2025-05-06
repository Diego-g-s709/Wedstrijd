namespace ITC2Wedstrijd.ViewModels
{
    public partial class BaseViewModel : ObservableObject
    {
        [ObservableProperty]
        private string title;

        [ObservableProperty]
        [NotifyPropertyChangedFor(nameof(IsNotBusy))]
        private bool isBusy;

        public bool IsNotBusy => !isBusy;

        [RelayCommand]
        public static async Task GoBackAsync()
        {
            await Shell.Current.GoToAsync("..");
        }

        [RelayCommand]
        public static async Task GoToClubAsync()
        {
            await Shell.Current.GoToAsync("//club");
        }

        [RelayCommand]
        public static async Task GoToCategorieAsync()
        {
            await Shell.Current.GoToAsync("//categorie");
        }

        [RelayCommand]
        public static async Task GoToSportAsync()
        {
            await Shell.Current.GoToAsync("//sport");
        }

        [RelayCommand]
        public static async Task GoToSpelerAsync()
        {
            await Shell.Current.GoToAsync("//speler");
        }

        [RelayCommand]
        public static async Task GoToPloegAsync()
        {
            await Shell.Current.GoToAsync("//ploeg");
        }

        [RelayCommand]
        public static async Task GoToWedstrijdAsync()
        {
            await Shell.Current.GoToAsync("//wedstrijden");
        }
    }
}