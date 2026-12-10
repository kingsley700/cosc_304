<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ include file="escape.jspf" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Register</title>
    <link rel="stylesheet" href="css/site.css">
    <link rel="stylesheet" href="css/register.css">
</head>
<body>
<%@ include file="header.jspf" %>

<main class="register-page">
    <div class="register-heading">
        <h1>Create your account</h1>
        <p>Enter your details below to get started.</p>
    </div>

    <form class="register-form" method="post" action="createAccount.jsp">
        <fieldset class="register-section">
            <legend>Personal information</legend>
            <div class="register-grid">
                <div class="register-field">
                    <label for="firstName">First name</label>
                    <input type="text" id="firstName" name="firstName" autocomplete="given-name" required>
                </div>
                <div class="register-field">
                    <label for="lastName">Last name</label>
                    <input type="text" id="lastName" name="lastName" autocomplete="family-name" required>
                </div>
                <div class="register-field">
                    <label for="email">Email</label>
                    <input type="email" id="email" name="email" autocomplete="email" required>
                </div>
                <div class="register-field">
                    <label for="phone">Phone number</label>
                    <input type="tel" id="phone" name="phone" autocomplete="tel" required>
                </div>
            </div>
        </fieldset>

        <fieldset class="register-section">
            <legend>Address</legend>
            <div class="register-grid">
                <div class="register-field register-field-wide">
                    <label for="address">Street address</label>
                    <input type="text" id="address" name="address" autocomplete="street-address" required>
                </div>
                <div class="register-field">
                    <label for="city">City</label>
                    <input type="text" id="city" name="city" autocomplete="address-level2" required>
                </div>
                <div class="register-field">
                    <label for="state">State or province</label>
                    <input type="text" id="state" name="state" autocomplete="address-level1" required>
                </div>
                <div class="register-field">
                    <label for="postalCode">Postal code</label>
                    <input type="text" id="postalCode" name="postalCode" autocomplete="postal-code" required>
                </div>
                <div class="register-field">
                    <label for="country">Country</label>
                    <select id="country" name="country" autocomplete="country-name" required>
                        <option value="">Select a country</option>
                        <option value="United States">United States</option>
                        <option value="Canada">Canada</option>
                    </select>
                </div>
            </div>
        </fieldset>

        <fieldset class="register-section">
            <legend>Account details</legend>
            <div class="register-grid">
                <div class="register-field">
                    <label for="username">Username</label>
                    <input type="text" id="username" name="username" autocomplete="username" required>
                </div>
                <div class="register-field">
                    <label for="password">Password</label>
                    <input type="password" id="password" name="password" autocomplete="new-password" required>
                </div>
                <div class="register-field">
                    <label for="confirmPassword">Confirm password</label>
                    <input type="password" id="confirmPassword" name="confirmPassword" autocomplete="new-password" required>
                </div>
            </div>
        </fieldset>

        <button class="register-submit" type="submit">Create account</button>
    </form>

<%
String accountCreationMessage = (String) session.getAttribute("accountCreationMessage");
session.removeAttribute("accountCreationMessage");
if (accountCreationMessage != null) {
%>
    <p class="register-message" role="alert"><%= escapeHtml(accountCreationMessage) %></p>
<%
}
%>

    <p class="register-login">Already have an account? <a href="login.jsp">Log in</a>.</p>
</main>
</body>
</html>
