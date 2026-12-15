create table venues (
  venue_id    varchar(5)  not null,
  venue_name  varchar(30) not null unique,
  location    varchar(50) not null,
  capacity    integer     not null check (capacity > 0),
  primary key (venue_id));

create table events (
  event_id    varchar(8)  not null,
  event_name  varchar(50) not null,
  event_date  date        not null,
  start_time  time        not null,
  end_time    time        not null,
  venue_id    varchar(5)  not null,
  check (end_time > start_time),
  primary key (event_id),
  foreign key (venue_id) references venues(venue_id),
  unique (venue_id, event_date, start_time));

create table attendees (
  attendee_id varchar(5)  not null,
  name        varchar(20) not null,
  email       varchar(40) not null unique,
  primary key (attendee_id));

create table tickets (
  ticket_id     varchar(8) not null,
  event_id      varchar(8) not null,
  attendee_id   varchar(5) not null,
  seat_number   varchar(5) not null,
  price         integer    not null check (price >= 0),
  purchase_date date       not null,
  primary key (ticket_id),
  foreign key (event_id)    references events(event_id),
  foreign key (attendee_id) references attendees(attendee_id),
  unique (event_id, seat_number));

-- speeds up finding all tickets of one event
create index idx_tickets_event on tickets(event_id);

-- venues (10)
insert into venues values
  ('V01', 'Venue_A', 'Building_A', 100),
  ('V02', 'Venue_B', 'Building_B', 200),
  ('V03', 'Venue_C', 'Building_C', 300),
  ('V04', 'Venue_D', 'Building_D', 400),
  ('V05', 'Venue_E', 'Building_E', 500),
  ('V06', 'Venue_F', 'Building_F', 600),
  ('V07', 'Venue_G', 'Building_G', 700),
  ('V08', 'Venue_H', 'Building_H', 800),
  ('V09', 'Venue_I', 'Building_I', 900),
  ('V10', 'Venue_J', 'Building_J', 1000);

-- events (10)
insert into events values
  ('E01', 'Event_A', '2026-12-01', '18:00', '20:00', 'V01'),
  ('E02', 'Event_B', '2026-12-02', '18:00', '20:00', 'V02'),
  ('E03', 'Event_C', '2026-12-03', '18:00', '20:00', 'V03'),
  ('E04', 'Event_D', '2026-12-04', '18:00', '20:00', 'V04'),
  ('E05', 'Event_E', '2026-12-05', '18:00', '20:00', 'V05'),
  ('E06', 'Event_F', '2026-12-06', '18:00', '20:00', 'V06'),
  ('E07', 'Event_G', '2026-12-07', '18:00', '20:00', 'V07'),
  ('E08', 'Event_H', '2026-12-08', '18:00', '20:00', 'V08'),
  ('E09', 'Event_I', '2026-12-09', '18:00', '20:00', 'V09'),
  ('E10', 'Event_J', '2026-12-10', '18:00', '20:00', 'V10');

-- attendees (12)
insert into attendees values
  ('A01', 'Attendee_A', 'a01@example.com'),
  ('A02', 'Attendee_B', 'a02@example.com'),
  ('A03', 'Attendee_C', 'a03@example.com'),
  ('A04', 'Attendee_D', 'a04@example.com'),
  ('A05', 'Attendee_E', 'a05@example.com'),
  ('A06', 'Attendee_F', 'a06@example.com'),
  ('A07', 'Attendee_G', 'a07@example.com'),
  ('A08', 'Attendee_H', 'a08@example.com'),
  ('A09', 'Attendee_I', 'a09@example.com'),
  ('A10', 'Attendee_J', 'a10@example.com'),
  ('A11', 'Attendee_K', 'a11@example.com'),
  ('A12', 'Attendee_L', 'a12@example.com');

-- tickets (20)
insert into tickets values
  ('T01', 'E01', 'A01', 'S01', 300, '2026-11-01'),
  ('T02', 'E01', 'A02', 'S02', 300, '2026-11-02'),
  ('T03', 'E01', 'A03', 'S03', 300, '2026-11-03'),
  ('T04', 'E01', 'A04', 'S04', 300, '2026-11-04'),
  ('T05', 'E02', 'A01', 'S01', 200, '2026-11-05'),
  ('T06', 'E02', 'A05', 'S02', 200, '2026-11-06'),
  ('T07', 'E02', 'A06', 'S03', 200, '2026-11-07'),
  ('T08', 'E03', 'A01', 'S01', 500, '2026-11-08'),
  ('T09', 'E03', 'A02', 'S02', 500, '2026-11-09'),
  ('T10', 'E03', 'A07', 'S03', 500, '2026-11-10'),
  ('T11', 'E04', 'A08', 'S01', 0, '2026-11-11'),
  ('T12', 'E04', 'A09', 'S02', 0, '2026-11-12'),
  ('T13', 'E05', 'A03', 'S01', 150, '2026-11-13'),
  ('T14', 'E05', 'A10', 'S02', 150, '2026-11-14'),
  ('T15', 'E06', 'A11', 'S01', 250, '2026-11-15'),
  ('T16', 'E07', 'A12', 'S01', 400, '2026-11-16'),
  ('T17', 'E08', 'A02', 'S01', 350, '2026-11-17'),
  ('T18', 'E09', 'A05', 'S01', 100, '2026-11-18'),
  ('T19', 'E10', 'A06', 'S01', 450, '2026-11-19'),
  ('T20', 'E10', 'A07', 'S02', 450, '2026-11-20');