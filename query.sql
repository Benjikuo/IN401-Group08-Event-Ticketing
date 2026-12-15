-- Q1 (JOIN): every ticket with attendee, event and venue
select t.ticket_id, a.name, e.event_name, e.event_date,
       v.venue_name, t.seat_number, t.price
from tickets t
join attendees a on a.attendee_id = t.attendee_id
join events    e on e.event_id    = t.event_id
join venues    v on v.venue_id    = e.venue_id
order by e.event_date, t.seat_number;

-- Q2 (GROUP BY): tickets sold and revenue per event
select e.event_id, e.event_name,
       count(t.ticket_id)        as tickets_sold,
       coalesce(sum(t.price), 0) as revenue
from events e
left join tickets t on t.event_id = e.event_id
group by e.event_id, e.event_name
order by revenue desc, e.event_id;

-- Q3 (VIEW): remaining seats per event
drop view if exists event_availability;
create view event_availability as
select e.event_id, e.event_name, e.event_date, v.venue_name, v.capacity,
       count(t.ticket_id)              as tickets_sold,
       v.capacity - count(t.ticket_id) as seats_left
from events e
join venues v on v.venue_id = e.venue_id
left join tickets t on t.event_id = e.event_id
group by e.event_id, e.event_name, e.event_date, v.venue_name, v.capacity;

select * from event_availability order by event_date;

-- Q4 (SUBQUERY): attendees who spent more than the average 
select a.attendee_id, a.name, sum(t.price) as total_spent
from attendees a
join tickets t on t.attendee_id = a.attendee_id
group by a.attendee_id, a.name
having sum(t.price) > (select avg(total)
                       from (select sum(price) as total
                             from tickets
                             group by attendee_id) as s)
order by total_spent desc, a.attendee_id;

-- Q5 (HAVING): attendees with tickets for more than one event
select a.attendee_id, a.name,
       count(distinct t.event_id) as events_count,
       group_concat(e.event_name, ', ')  as events
from attendees a
join tickets t on t.attendee_id = a.attendee_id
join events  e on e.event_id    = t.event_id
group by a.attendee_id, a.name
having count(distinct t.event_id) > 1
order by events_count desc, a.attendee_id;