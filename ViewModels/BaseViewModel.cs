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
            await Task.CompletedTask; // Placeholder for any async work
            Shell.Current.CurrentItem = Shell.Current.Items.ElementAt(2);
        }

        [RelayCommand]
        public static async Task GoToCategorieAsync()
        {
            await Task.CompletedTask; // Placeholder for any async work
            Shell.Current.CurrentItem = Shell.Current.Items.ElementAt(1);
        }

        [RelayCommand]
        public static async Task GoToSportAsync()
        {
            await Task.CompletedTask; // Placeholder for any async work
            Shell.Current.CurrentItem = Shell.Current.Items.ElementAt(3);
        }

        [RelayCommand]
        public static async Task GoToSpelerAsync()
        {
            await Task.CompletedTask; // Placeholder for any async work
            Shell.Current.CurrentItem = Shell.Current.Items.ElementAt(4);
        }

        [RelayCommand]
        public static async Task GoToPloegAsync()
        {
            await Task.CompletedTask; // Placeholder for any async work
            Shell.Current.CurrentItem = Shell.Current.Items.ElementAt(5);
        }

        [RelayCommand]
        public static async Task GoToWedstrijdAsync()
        {
            await Task.CompletedTask; // Placeholder for any async work
            Shell.Current.CurrentItem = Shell.Current.Items.ElementAt(6);
        }
    }
}