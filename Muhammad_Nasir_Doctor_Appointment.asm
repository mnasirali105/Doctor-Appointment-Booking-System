; MUHAMMAD NASIR / ROLL 20 - 8086 DOS Assembly teaching implementation.
; MASM/TASM 16-bit source. DOES NOT RUN in native Windows 64-bit terminal.
; Independent DOS version: up to 8 active patients, names up to 20 chars,
; five doctors, four time slots; list and cancel by 1-based record number.
; Appointment numbers in this source are record numbers (1..8), unlike
; the nonreused booking IDs in the PowerShell demonstration.
.model small
.stack 100h
.data
head db 13,10,'DOCTOR APPOINTMENT SYSTEM - MUHAMMAD NASIR, ROLL 20',13,10,'$'
menu db 13,10,'1. View doctors',13,10,'2. View slots',13,10,'3. Book appointment',13,10,'4. View all appointments',13,10,'5. Cancel by record number',13,10,'6. Exit',13,10,'Option: $'
docs db 13,10,'1. General Physician - Rs 500',13,10,'2. Dentist - Rs 700',13,10,'3. Eye Specialist - Rs 600',13,10,'4. Child Specialist - Rs 800',13,10,'5. Skin Specialist - Rs 900',13,10,'$'
slots db 13,10,'1. 10:00 AM',13,10,'2. 11:00 AM',13,10,'3. 12:00 PM',13,10,'4. 02:00 PM',13,10,'$'
pname db 13,10,'Enter patient name (1-20 chars): $'
pdoc db 13,10,'Choose doctor (1-5): $'
pslot db 13,10,'Choose slot (1-4): $'
pid db 13,10,'Record number to cancel (1-8): $'
invalid db 13,10,'Invalid input or name. Try again.$'
full db 13,10,'All 8 appointment records are occupied.$'
occupied db 13,10,'Doctor is already booked at this time.$'
success db 13,10,'Appointment booked! Record number: $'
none db 13,10,'No appointments to display.$'
notfound db 13,10,'Record not active.$'
canceled db 13,10,'Appointment cancelled.$'
bye db 13,10,'Goodbye.$'
label_record db 13,10,'Record: $'
label_patient db '  Patient: $'
label_doctor db '  Doctor number: $'
label_slot db '  Slot number: $'
line db 13,10,'$'
choicebuf db 3,0,3 dup(0)
namebuf db 21,0,21 dup(0)
active db 8 dup(0)
docnum db 8 dup(0)
slotnum db 8 dup(0)
namelen db 8 dup(0)
names db 160 dup(' ')
newdoc db 0
newslot db 0
record dw 0
idx dw 0
loopidx dw 0
.code
main proc
 mov ax,@data
 mov ds,ax
 lea dx,head
 call print_str
main_loop:
 lea dx,menu
 call print_str
 call read_choice
 cmp al,1
 je show_docs
 cmp al,2
 je show_slots
 cmp al,3
 je book
 cmp al,4
 je list_appts
 cmp al,5
 je cancel_appt
 cmp al,6
 je finish
 jmp bad_input
show_docs:
 lea dx,docs
 call print_str
 jmp main_loop
show_slots:
 lea dx,slots
 call print_str
 jmp main_loop
bad_input:
 lea dx,invalid
 call print_str
 jmp main_loop
book:
 mov si,0
find_free:
 cmp si,8
 jae no_room
 cmp active[si],0
 je got_free
 inc si
 jmp find_free
no_room:
 lea dx,full
 call print_str
 jmp main_loop
got_free:
 mov record,si
 lea dx,pname
 call print_str
 lea dx,namebuf
 mov ah,0ah
 int 21h
 xor cx,cx
 mov cl,namebuf+1
 cmp cx,0
 je bad_input
 cmp cx,20
 ja bad_input
 mov bx,record
 mov namelen[bx],cl
 ; Copy characters to names[record*20], ignoring DOS input buffer header.
 mov ax,bx
 mov bx,20
 mul bx
 mov di,ax
 lea si,namebuf+2
copy_name:
 mov al,[si]
 mov names[di],al
 inc si
 inc di
 loop copy_name
 lea dx,docs
 call print_str
 lea dx,pdoc
 call print_str
 call read_choice
 cmp al,1
 jb bad_input
 cmp al,5
 ja bad_input
 mov newdoc,al
 lea dx,slots
 call print_str
 lea dx,pslot
 call print_str
 call read_choice
 cmp al,1
 jb bad_input
 cmp al,4
 ja bad_input
 mov newslot,al
 xor si,si
check_conflict:
 cmp si,8
 jae save_booking
 cmp active[si],0
 je check_next
 mov al,docnum[si]
 cmp al,newdoc
 jne check_next
 mov al,slotnum[si]
 cmp al,newslot
 je conflict
check_next:
 inc si
 jmp check_conflict
conflict:
 lea dx,occupied
 call print_str
 jmp main_loop
save_booking:
 mov bx,record
 mov active[bx],1
 mov al,newdoc
 mov docnum[bx],al
 mov al,newslot
 mov slotnum[bx],al
 lea dx,success
 call print_str
 mov ax,record
 inc ax
 call print_num
 jmp main_loop
list_appts:
 xor si,si
 mov loopidx,0
list_loop:
 cmp si,8
 jae list_end
 cmp active[si],0
 je list_next
 inc loopidx
 lea dx,label_record
 call print_str
 mov ax,si
 inc ax
 call print_num
 lea dx,label_patient
 call print_str
 mov bx,si
 mov ax,bx
 mov bx,20
 mul bx
 mov di,ax
 mov bx,si
 xor cx,cx
 mov cl,namelen[bx]
print_name:
 cmp cx,0
 je print_details
 mov dl,names[di]
 mov ah,02h
 int 21h
 inc di
 dec cx
 jmp print_name
print_details:
 lea dx,label_doctor
 call print_str
 xor ax,ax
 mov al,docnum[si]
 call print_num
 lea dx,label_slot
 call print_str
 xor ax,ax
 mov al,slotnum[si]
 call print_num
list_next:
 inc si
 jmp list_loop
list_end:
 cmp loopidx,0
 jne main_loop
 lea dx,none
 call print_str
 jmp main_loop
cancel_appt:
 lea dx,pid
 call print_str
 call read_choice
 cmp al,1
 jb cancel_missing
 cmp al,8
 ja cancel_missing
 xor ah,ah
 dec ax
 mov bx,ax
 cmp active[bx],0
 je cancel_missing
 mov active[bx],0
 lea dx,canceled
 call print_str
 jmp main_loop
cancel_missing:
 lea dx,notfound
 call print_str
 jmp main_loop
finish:
 lea dx,bye
 call print_str
 mov ax,4c00h
 int 21h
main endp
print_str proc
 mov ah,09h
 int 21h
 ret
print_str endp
read_choice proc
 lea dx,choicebuf
 mov ah,0ah
 int 21h
 cmp choicebuf+1,1
 jne read_bad
 mov al,choicebuf+2
 cmp al,'0'
 jb read_bad
 cmp al,'9'
 ja read_bad
 sub al,'0'
 ret
read_bad:
 mov al,255
 ret
read_choice endp
print_num proc
 push ax
 push bx
 push cx
 push dx
 mov bx,10
 xor cx,cx
 cmp ax,0
 jne pn_loop
 mov dl,'0'
 mov ah,02h
 int 21h
 jmp pn_end
pn_loop:
 xor dx,dx
 div bx
 push dx
 inc cx
 cmp ax,0
 jne pn_loop
pn_print:
 pop dx
 add dl,'0'
 mov ah,02h
 int 21h
 loop pn_print
pn_end:
 pop dx
 pop cx
 pop bx
 pop ax
 ret
print_num endp
end main
