$base = "c:\Users\Youcode\Desktop\staffna"
cd $base

$folders = @(
    "assets\Candidate_Profile",
    "assets\Modals",
    "assets\Recruiter_Dashboard",
    "assets\Admin_Settings",
    "assets\Company_Management",
    "assets\Assets"
)

foreach ($f in $folders) {
    if (!(Test-Path $f)) {
        New-Item -ItemType Directory -Path $f | Out-Null
    }
}

$moves = @{
    "1440w default.png" = "assets\Candidate_Profile\"
    "1440w default (2).png" = "assets\Candidate_Profile\"
    "1440w default (4).png" = "assets\Candidate_Profile\"
    "PROFILE.png" = "assets\Candidate_Profile\"
    "PROFILE (1).png" = "assets\Candidate_Profile\"
    "Personal Info.png" = "assets\Candidate_Profile\"
    "Personal Info (1).png" = "assets\Candidate_Profile\"
    "Personal Info (2).png" = "assets\Candidate_Profile\"
    "Skills.png" = "assets\Candidate_Profile\"
    "Languages.png" = "assets\Candidate_Profile\"
    "Education.png" = "assets\Candidate_Profile\"
    "Work Experience.png" = "assets\Candidate_Profile\"
    "Certifications & Credentials.png" = "assets\Candidate_Profile\"
    "Saved Jobs.png" = "assets\Candidate_Profile\"
    "Saved Jobs (1).png" = "assets\Candidate_Profile\"
    "Saved Jobs (2).png" = "assets\Candidate_Profile\"
    "Application History.png" = "assets\Candidate_Profile\"

    "1440w default (1).png" = "assets\Modals\"
    "1440w default (3).png" = "assets\Modals\"
    "Container.png" = "assets\Modals\"
    "Html → Body.png" = "assets\Modals\"
    "Experience.png" = "assets\Modals\"
    "POST MODALE.png" = "assets\Modals\"
    "Submit.png" = "assets\Modals\"
    "Upload Your CV.png" = "assets\Modals\"
    "Upload Your CV (1).png" = "assets\Modals\"

    "Dashboard.png" = "assets\Recruiter_Dashboard\"
    "Candidates.png" = "assets\Recruiter_Dashboard\"
    "jobs applay.png" = "assets\Recruiter_Dashboard\"
    "Tag Management (Modern).png" = "assets\Recruiter_Dashboard\"
    "Tag Management (Modern) (1).png" = "assets\Recruiter_Dashboard\"

    "Administrators.png" = "assets\Admin_Settings\"
    "Create Admin.png" = "assets\Admin_Settings\"

    "Company.png" = "assets\Company_Management\"
    "Company (1).png" = "assets\Company_Management\"
    "Departments.png" = "assets\Company_Management\"
    "Departments (1).png" = "assets\Company_Management\"
    "articles.png" = "assets\Company_Management\"
    "articles (1).png" = "assets\Company_Management\"

    "Background.png" = "assets\Assets\"
    "Background (1).png" = "assets\Assets\"
    "Background (2).png" = "assets\Assets\"
}

foreach ($file in $moves.Keys) {
    if (Test-Path $file) {
        Move-Item -Path $file -Destination $moves[$file]
    }
}
