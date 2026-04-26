import streamlit as st
import snowflake.connector
import pandas as pd
import plotly.express as px

st.set_page_config(page_title="Bookshop Dashboard", page_icon="📚", layout="wide")

# Connexion Snowflake
@st.cache_resource
def get_connection():
    return snowflake.connector.connect(
        account='cggybuo-cu95626',
        user='sahra02',
        password='T0uch3P@5byebye',
        database='BOOKSHOP',
        warehouse='COMPUTE_WH',
        role='ACCOUNTADMIN'
    )

@st.cache_data
def run_query(query):
    conn = get_connection()
    return pd.read_sql(query, conn)

# Header
st.title("📚 Bookshop - Dashboard des Ventes")
st.markdown("---")

# KPIs
col1, col2, col3, col4 = st.columns(4)

total_ventes = run_query("SELECT COUNT(*) as total FROM BOOKSHOP.MARTS.OBT_SALES")
total_ca = run_query("SELECT SUM(TOTAL_AMOUNT) as ca FROM BOOKSHOP.MARTS.OBT_SALES")
total_clients = run_query("SELECT COUNT(DISTINCT CUSTOMER_CODE) as clients FROM BOOKSHOP.MARTS.OBT_SALES")
total_livres = run_query("SELECT COUNT(DISTINCT BOOK_CODE) as livres FROM BOOKSHOP.MARTS.OBT_SALES")

with col1:
    st.metric("🛒 Total Ventes", total_ventes['TOTAL'][0])
with col2:
    st.metric("💰 Chiffre d'Affaires", f"{total_ca['CA'][0]:,.0f} FCFA")
with col3:
    st.metric("👥 Clients", total_clients['CLIENTS'][0])
with col4:
    st.metric("📖 Livres vendus", total_livres['LIVRES'][0])

st.markdown("---")

# Graphes ligne 1
col1, col2 = st.columns(2)

with col1:
    st.subheader("📅 Ventes par mois")
    df_mois = run_query("""
        SELECT MOIS, COUNT(*) as nb_ventes, SUM(PU * QTE) as ca
        FROM BOOKSHOP.MARTS.OBT_SALES
        GROUP BY MOIS
        ORDER BY ca DESC
    """)
    fig = px.bar(df_mois, x='MOIS', y='NB_VENTES', color='CA',
                 color_continuous_scale='Blues')
    st.plotly_chart(fig, use_container_width=True)

with col2:
    st.subheader("📚 Ventes par catégorie")
    df_cat = run_query("""
        SELECT CATEGORIE, COUNT(*) as nb_ventes, SUM(PU * QTE) as ca
        FROM BOOKSHOP.MARTS.OBT_SALES
        GROUP BY CATEGORIE
        ORDER BY ca DESC
    """)
    fig = px.pie(df_cat, values='NB_VENTES', names='CATEGORIE',
                 color_discrete_sequence=px.colors.sequential.Blues_r)
    st.plotly_chart(fig, use_container_width=True)

# Graphes ligne 2
col1, col2 = st.columns(2)

with col1:
    st.subheader("👥 Top clients par CA")
    df_clients = run_query("""
        SELECT CUSTOMER_NOM, SUM(TOTAL_AMOUNT) as ca
        FROM BOOKSHOP.MARTS.OBT_SALES
        GROUP BY CUSTOMER_NOM
        ORDER BY ca DESC
        LIMIT 10
    """)
    fig = px.bar(df_clients, x='CUSTOMER_NOM', y='CA',
                 color_discrete_sequence=['#1f77b4'])
    st.plotly_chart(fig, use_container_width=True)

with col2:
    st.subheader("📖 Top livres vendus")
    df_livres = run_query("""
        SELECT BOOK_INTITULE, SUM(QTE) as total_qte
        FROM BOOKSHOP.MARTS.OBT_SALES
        GROUP BY BOOK_INTITULE
        ORDER BY total_qte DESC
        LIMIT 10
    """)
    fig = px.bar(df_livres, x='TOTAL_QTE', y='BOOK_INTITULE',
                 orientation='h',
                 color_discrete_sequence=['#1f77b4'])
    st.plotly_chart(fig, use_container_width=True)

# Graphes ligne 3
col1, col2 = st.columns(2)

with col1:
    st.subheader("📆 Ventes par jour de la semaine")
    df_jour = run_query("""
        SELECT JOUR, COUNT(*) as nb_ventes
        FROM BOOKSHOP.MARTS.OBT_SALES
        GROUP BY JOUR
        ORDER BY nb_ventes DESC
    """)
    fig = px.bar(df_jour, x='JOUR', y='NB_VENTES',
                 color_discrete_sequence=['#1f77b4'])
    st.plotly_chart(fig, use_container_width=True)

with col2:
    st.subheader("💳 Montant payé vs Total")
    df_paiement = run_query("""
        SELECT CUSTOMER_NOM,
               SUM(TOTAL_AMOUNT) as total_amount,
               SUM(TOTAL_PAID) as total_paid
        FROM BOOKSHOP.MARTS.OBT_SALES
        GROUP BY CUSTOMER_NOM
        ORDER BY total_amount DESC
    """)
    fig = px.bar(df_paiement, x='CUSTOMER_NOM',
                 y=['TOTAL_AMOUNT', 'TOTAL_PAID'],
                 barmode='group',
                 color_discrete_sequence=['#1f77b4', '#ff7f0e'])
    st.plotly_chart(fig, use_container_width=True)

# Table OBT complète
st.markdown("---")
st.subheader("📋 Table OBT Sales complète")
df_obt = run_query("SELECT * FROM BOOKSHOP.MARTS.OBT_SALES LIMIT 100")
st.dataframe(df_obt, use_container_width=True)