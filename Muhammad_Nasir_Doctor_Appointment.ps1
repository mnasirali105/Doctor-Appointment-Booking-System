$ErrorActionPreference = 'Stop'
$student = 'Muhammad Nasir'
$roll = '20'
$doctors = @(
    [pscustomobject]@{Name='General Physician';Fee=500},
    [pscustomobject]@{Name='Dentist';Fee=700},
    [pscustomobject]@{Name='Eye Specialist';Fee=600},
    [pscustomobject]@{Name='Child Specialist';Fee=800},
    [pscustomobject]@{Name='Skin Specialist';Fee=900}
)
$slots = @('10:00 AM','11:00 AM','12:00 PM','02:00 PM')
$appointments = [System.Collections.ArrayList]::new()
$nextId = 1
function Read-Number([string]$prompt,[int]$min,[int]$max) {
    while($true) {
        $inputText = Read-Host $prompt
        $number = 0
        if ([int]::TryParse($inputText,[ref]$number) -and $number -ge $min -and $number -le $max) {return $number}
        Write-Host "Please enter a valid number ($min-$max)." -ForegroundColor Yellow
    }
}
function Read-PatientName {
    while($true) {
        $name = (Read-Host 'Enter patient name').Trim()
        if ($name.Length -ge 2 -and $name.Length -le 50 -and $name -match '^[\p{L}][\p{L} .''-]*$') { return $name }
        Write-Host 'Use a name of 2-50 characters (letters, spaces, apostrophe, hyphen or period).' -ForegroundColor Yellow
    }
}
function Show-Doctors {
    Write-Host "`n----------- AVAILABLE DOCTORS -----------" -ForegroundColor Cyan
    for ($i=0;$i -lt $doctors.Count;$i++) { Write-Host ('{0}. {1} - Rs {2}' -f ($i+1),$doctors[$i].Name,$doctors[$i].Fee) }
}
function Show-Slots {
    Write-Host "`n------------- TIME SLOTS --------------" -ForegroundColor Cyan
    for ($i=0;$i -lt $slots.Count;$i++) { Write-Host ('{0}. {1}' -f ($i+1),$slots[$i]) }
}
function Show-Appointments {
    Write-Host "`n============= ALL APPOINTMENTS =============" -ForegroundColor Cyan
    if ($appointments.Count -eq 0) {Write-Host 'No appointments booked yet.'; return}
    foreach($a in $appointments) {
        Write-Host ('ID: {0} | Patient: {1} | Doctor: {2} | Time: {3} | Fee: Rs {4}' -f $a.Id,$a.Patient,$a.Doctor,$a.Time,$a.Fee)
    }
    Write-Host ('Total active appointments: {0}' -f $appointments.Count)
}
while($true) {
    Write-Host "`n==============================================" -ForegroundColor Cyan
    Write-Host '        DOCTOR APPOINTMENT BOOKING SYSTEM' -ForegroundColor Cyan
    Write-Host ('        Project: {0} | Roll: {1}' -f $student,$roll) -ForegroundColor Cyan
    Write-Host '==============================================' -ForegroundColor Cyan
    Write-Host '1. View doctors and consultation fees'
    Write-Host '2. View time slots'
    Write-Host '3. Book a new patient appointment'
    Write-Host '4. View all patient appointments'
    Write-Host '5. Cancel an appointment by ID'
    Write-Host '6. Exit'
    $choice = Read-Number 'Choose option (1-6)' 1 6
    switch ($choice) {
        1 { Show-Doctors }
        2 { Show-Slots }
        3 {
            $patient = Read-PatientName
            Show-Doctors
            $doc = Read-Number 'Choose doctor (1-5)' 1 5
            Show-Slots
            $slot = Read-Number 'Choose time slot (1-4)' 1 4
            $occupied = $false
            foreach($existing in $appointments) {
                if ($existing.DoctorIndex -eq $doc -and $existing.SlotIndex -eq $slot) { $occupied=$true; break }
            }
            if($occupied) {
                Write-Host 'This doctor is already booked at that time. Choose another slot.' -ForegroundColor Yellow
            } else {
                $a=[pscustomobject]@{Id=$nextId;Patient=$patient;DoctorIndex=$doc;SlotIndex=$slot;Doctor=$doctors[$doc-1].Name;Time=$slots[$slot-1];Fee=$doctors[$doc-1].Fee}
                [void]$appointments.Add($a)
                Write-Host "`nAppointment booked successfully!" -ForegroundColor Green
                Write-Host ('Appointment ID: {0}' -f $a.Id)
                Write-Host ('Patient: {0}' -f $a.Patient)
                Write-Host ('Doctor: {0}' -f $a.Doctor)
                Write-Host ('Time: {0}' -f $a.Time)
                Write-Host ('Consultation fee: Rs {0}' -f $a.Fee)
                $nextId++
            }
        }
        4 {Show-Appointments}
        5 {
            if($appointments.Count -eq 0){ Write-Host 'No appointment available to cancel.'; break }
            Show-Appointments
            $id = Read-Number 'Enter appointment ID to cancel (1-999999)' 1 999999
            $target=$null
            foreach($a in $appointments){if($a.Id -eq $id){$target=$a;break}}
            if($null -eq $target) {Write-Host 'Appointment ID not found.' -ForegroundColor Yellow}
            else { [void]$appointments.Remove($target); Write-Host ('Appointment {0} for {1} cancelled.' -f $target.Id,$target.Patient) -ForegroundColor Green }
        }
        6 {Write-Host 'Goodbye!';exit 0}
    }
    [void](Read-Host "`nPress Enter to return to the main menu")
}
