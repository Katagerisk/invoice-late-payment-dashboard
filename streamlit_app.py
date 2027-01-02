import streamlit as st

conn = st.connection("snowflake")
session = conn.session()

st.title("Late Invoice Checker")

choice = st.selectbox("Disputed?", ["Yes", "No"])

df = session.table("FINOPS_BI.FINOPS_BI_OPERATIONS.RAW_INVOICES").to_pandas()
df = df[df["DISPUTED"] == choice]

st.metric("Total invoices", len(df))
st.metric("Late invoices", int((df["DAYS_LATE"] > 0).sum()))
st.dataframe(df)
