using System.Net.Http.Json;

namespace ITC2Wedstrijd.ViewModels;

public partial class TeamsApiViewModel : BaseViewModel
{
    [ObservableProperty]
    private ObservableCollection<ApiTeam> teams = new();

    [ObservableProperty]
    private string searchTerm;

    private List<ApiTeam> allTeams = new();

    public TeamsApiViewModel()
    {
        Title = "Teams API";
    }

    [RelayCommand]
    public async Task FetchTeamsAsync()
    {
        if (IsBusy) return;
        try
        {
            IsBusy = true;
            using var client = new HttpClient();
            var response = await client.GetFromJsonAsync<ApiTeamResponse>("https://www.thesportsdb.com/api/v1/json/3/search_all_teams.php?s=Soccer&c=Belgium");
            allTeams = response?.teams ?? new List<ApiTeam>();
            Teams = new ObservableCollection<ApiTeam>(allTeams);
        }
        catch (Exception ex)
        {
            await Shell.Current.DisplayAlert("Fout", $"Kon teams niet ophalen: {ex.Message}", "OK");
        }
        finally
        {
            IsBusy = false;
        }
    }

    [RelayCommand]
    public async Task SearchTeamsAsync(string searchTerm)
    {
        if (IsBusy) return;
        try
        {
            IsBusy = true;
            if (allTeams == null || allTeams.Count == 0)
            {
                // Vul allTeams als deze nog leeg is
                using var client = new HttpClient();
                var response = await client.GetFromJsonAsync<ApiTeamResponse>("https://www.thesportsdb.com/api/v1/json/3/search_all_teams.php?s=Soccer&c=Belgium");
                allTeams = response?.teams ?? new List<ApiTeam>();
            }
            IEnumerable<ApiTeam> filtered;
            if (string.IsNullOrWhiteSpace(searchTerm))
            {
                filtered = allTeams;
            }
            else
            {
                filtered = allTeams.Where(t => t.strTeam != null && t.strTeam.Contains(searchTerm, StringComparison.OrdinalIgnoreCase));
            }
            Teams = new ObservableCollection<ApiTeam>(filtered);
        }
        catch (Exception ex)
        {
            await Shell.Current.DisplayAlert("Fout", $"Kon teams niet zoeken: {ex.Message}", "OK");
        }
        finally
        {
            IsBusy = false;
        }
    }
}