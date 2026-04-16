package com.deepak.dao;

import com.deepak.model.Slot;
import com.deepak.util.HibernateUtil;
import org.hibernate.Session;
import org.hibernate.Transaction;
import org.hibernate.query.Query;
import java.util.List;

public class SlotDAO {

    /**
     * Saves a new availability slot created by a doctor
     */
    public void saveSlot(Slot slot) {
        Transaction transaction = null;
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            transaction = session.beginTransaction();
            session.persist(slot);
            transaction.commit();
        } catch (Exception e) {
            if (transaction != null) transaction.rollback();
            e.printStackTrace();
        }
    }

    /**
     * Fetches a single slot by its Primary Key
     * Required by BookAppointmentServlet
     */
    public Slot getSlotById(int id) {
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            return session.get(Slot.class, id);
        } catch (Exception e) {
            e.printStackTrace();
            return null;
        }
    }

    /**
     * Updates an existing slot (e.g., marking it as isBooked = true)
     * Required by BookAppointmentServlet
     */
    public void updateSlot(Slot slot) {
        Transaction transaction = null;
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            transaction = session.beginTransaction();
            session.merge(slot); // merge is used in Hibernate 6 for updates
            transaction.commit();
        } catch (Exception e) {
            if (transaction != null) transaction.rollback();
            e.printStackTrace();
        }
    }

    /**
     * Fetches all available (not booked) slots for a specific doctor
     */
    public List<Slot> getAvailableSlotsByDoctor(int doctorId) {
        try (Session session = HibernateUtil.getSessionFactory().openSession()) {
            Query<Slot> query = session.createQuery(
                "FROM Slot WHERE doctor.id = :did AND isBooked = false", Slot.class);
            query.setParameter("did", doctorId);
            return query.list();
        } catch (Exception e) {
            e.printStackTrace();
            return null;
        }
    }
}