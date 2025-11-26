## Publishing a Project

In ManiVault-based applications, a **published project** is a special, “baked” variant of a normal project. Published projects are typically used in **tailor-made applications** and viewer distributions, where you want a controlled experience for end users.

An application or viewer will often contain one or more published projects. While publishing is not mandatory, it can be very useful in scenarios where you want to ship a fixed layout and a restricted set of tools.

---

### What is a published project?

Conceptually, you can think of a published project as a **read-only, baked project**:

- The **view layout is fixed**  
  Users cannot freely rearrange or add/remove views (unless explicitly allowed by the viewer).

- The **locations of view plugins are fixed**  
  Which views are present, and where they appear in the layout, is defined by the publisher.

- The set of **plugins that users can add later from the UI can be limited**  
  You can restrict which additional plugins can be created from the UI *after* the published project is loaded.  
  This does **not** remove plugins that are already part of the published layout; it only affects what users can add themselves at runtime.

In other words: a published project wraps up your data + layout + plugin configuration into a controlled package that can be embedded into an application.

> **Note**  
> In future versions we plan to add more fine-grained control over how the published project is presented to the user (for example, which parts of the UI are visible, which interactions are allowed, etc.).

---

### When should you publish a project?

Publishing is especially useful when:

- You are building a **tailor-made viewer** for a specific workflow or audience.
- You want to distribute a **demo or showcase** with a curated layout and limited controls.
- You need to **lock down the analysis environment**, so users can explore but not change the core setup.
- You want to ensure **reproducible layouts** across installations (everyone sees the same views in the same places).

If you are working on an exploratory analysis for yourself, a normal (unpublished) project is usually sufficient. When that analysis turns into something you want to ship to others as a stable product, it’s a good candidate for publishing.

---

### Preparing a project for publishing

Before you publish, it helps to:

1. **Finalize the view layout**
   - Open the project in your ManiVault-based application.
   - Arrange views (scatter plots, embeddings, tables, etc.) exactly as you want end users to see them.
   - Remove temporary or experimental views that shouldn’t be part of the shipped experience.

2. **Select and configure plugins**
   - Load only the plugins you want to appear in the final layout.
   - Configure their options (color schemes, selections, filters, etc.) as needed.

3. **Save the project**
   - Save the project in its final state so the publisher has a clean, consistent starting point.

---

### Publishing a project

> The exact UI labels and menu locations may differ slightly between applications built on ManiVault. The steps below describe the typical flow; adapt them to your viewer’s terminology.

1. **Open the project you want to publish**
   - Start your ManiVault-based viewer.
   - Load the project that you prepared in the previous section.

2. **Open the publish command**
   - In the main window, go to:
     ```text
     Main menu → Publish project…
     ```
   - This opens the publish dialog or wizard.

   ![Publish project dialog](images/publish-project-dialog.png)  
   *Example of the “Publish project” dialog.*

3. **Choose basic metadata**
   - Set the **published project name** (this is what end users will see in the application).
   - Optionally specify:
     - A **version** for the published project.
     - A **description** or subtitle that explains what the project is about.

4. **Configure layout and read-only behavior**
   - Confirm that the current view layout should be **fixed** for the published version.
   - Decide whether end users are allowed to:
     - Open new views.
     - Close existing views.
     - Rearrange the layout.
   - In most tailor-made applications you’ll keep these actions disabled to preserve the curated experience.

5. **Limit which plugins users can add later (optional but recommended)**
   - Configure which plugins are allowed to be **added from the UI** once the published project is loaded.
   - Typically this is done via a **plugin settings** section in the publish dialog. Click the **gear icon** to open the detailed settings popup.

     ![Plugin settings popup](images/publish-plugin-settings-popup.png)  
     *Plugin settings popup opened via the gear icon.*

   - In the settings popup:
     - Enable only the plugins that users should be able to add from the UI.
     - Disable plugins that are experimental, irrelevant, or internal-only.
   - This restriction only affects plugins that users can **create from the UI**; any plugins already present in the published layout remain available.

6. **Choose the output location**
   - Select where the published project should be saved (for example, a projects directory that will later be packaged with your application).
   - Confirm the file name and location.

7. **Publish**
   - Start the publishing process.
   - Once it completes, you will have a **published project artifact** that can be included in your ManiVault-based application or distributed to users as part of a viewer.

---

### Using a published project in an application

After publishing, the resulting project is typically:

- **Bundled with an application/viewer**, so that:
  - The viewer opens directly into the published project at startup, or
  - The project appears in a list of available projects on the start page.

- **Treated as read-only**:
  - Users can explore, filter, zoom, and interact, but they cannot overwrite or fundamentally change the underlying published configuration.
  - Depending on your application, users may still be able to **save their own copies** or **derived projects** separately, without modifying the original published project.

- **Optionally restricted in terms of new plugins**:
  - Users may be prevented from adding new plugin instances from the UI, depending on how you configured plugin limits during publishing.
  - Plugins that are already part of the published layout continue to function as normal.

How exactly a published project is discovered and presented (start page entries, menu items, etc.) is determined by your application’s configuration (for example, via project DSNs or app-specific configuration files).

---

### Summary

- A **published project** is a **read-only, baked** variant of a regular project, primarily used in **tailor-made applications**.
- Publishing lets you fix:
  - The **view layout**,
  - The **positions of view plugins**,
  - And **which additional plugins users can add later from the UI**.
- This creates a controlled, reproducible viewing experience for end users.
- In future versions, more fine-grained control will be added to further customize how a published project is presented in the UI.
## Publishing a Project

In ManiVault-based applications, a **published project** is a special, “baked” variant of a normal project. Published projects are typically used in **tailor-made applications** and viewer distributions, where you want a controlled experience for end users.

An application or viewer will often contain one or more published projects. While publishing is not mandatory, it can be very useful in scenarios where you want to ship a fixed layout and a restricted set of tools.

---

### What is a published project?

Conceptually, you can think of a published project as a **read-only, baked project**:

- The **view layout is fixed**  
  Users cannot freely rearrange or add/remove views (unless explicitly allowed by the viewer).

- The **locations of view plugins are fixed**  
  Which views are present, and where they appear in the layout, is defined by the publisher.

- The set of **plugins that users can add later from the UI can be limited**  
  You can restrict which additional plugins can be created from the UI *after* the published project is loaded.  
  This does **not** remove plugins that are already part of the published layout; it only affects what users can add themselves at runtime.

In other words: a published project wraps up your data + layout + plugin configuration into a controlled package that can be embedded into an application.

> **Note**  
> In future versions we plan to add more fine-grained control over how the published project is presented to the user (for example, which parts of the UI are visible, which interactions are allowed, etc.).

---

### When should you publish a project?

Publishing is especially useful when:

- You are building a **tailor-made viewer** for a specific workflow or audience.
- You want to distribute a **demo or showcase** with a curated layout and limited controls.
- You need to **lock down the analysis environment**, so users can explore but not change the core setup.
- You want to ensure **reproducible layouts** across installations (everyone sees the same views in the same places).

If you are working on an exploratory analysis for yourself, a normal (unpublished) project is usually sufficient. When that analysis turns into something you want to ship to others as a stable product, it’s a good candidate for publishing.

---

### Preparing a project for publishing

Before you publish, it helps to:

1. **Finalize the view layout**
   - Open the project in your ManiVault-based application.
   - Arrange views (scatter plots, embeddings, tables, etc.) exactly as you want end users to see them.
   - Remove temporary or experimental views that shouldn’t be part of the shipped experience.

2. **Select and configure plugins**
   - Load only the plugins you want to appear in the final layout.
   - Configure their options (color schemes, selections, filters, etc.) as needed.

3. **Save the project**
   - Save the project in its final state so the publisher has a clean, consistent starting point.

---

### Publishing a project

> The exact UI labels and menu locations may differ slightly between applications built on ManiVault. The steps below describe the typical flow; adapt them to your viewer’s terminology.

1. **Open the project you want to publish**
   - Start your ManiVault-based viewer.
   - Load the project that you prepared in the previous section.

2. **Open the publish command**
   - In the main window, go to:
     ```text
     Main menu → Publish project…
     ```
   - This opens the publish dialog or wizard.

   ![Publish project dialog](images/publish-project-dialog.png)  
   *Example of the “Publish project” dialog.*

3. **Choose basic metadata**
   - Set the **published project name** (this is what end users will see in the application).
   - Optionally specify:
     - A **version** for the published project.
     - A **description** or subtitle that explains what the project is about.

4. **Configure layout and read-only behavior**
   - Confirm that the current view layout should be **fixed** for the published version.
   - Decide whether end users are allowed to:
     - Open new views.
     - Close existing views.
     - Rearrange the layout.
   - In most tailor-made applications you’ll keep these actions disabled to preserve the curated experience.

5. **Limit which plugins users can add later (optional but recommended)**
   - Configure which plugins are allowed to be **added from the UI** once the published project is loaded.
   - Typically this is done via a **plugin settings** section in the publish dialog. Click the **gear icon** to open the detailed settings popup.

     ![Plugin settings popup](images/publish-plugin-settings-popup.png)  
     *Plugin settings popup opened via the gear icon.*

   - In the settings popup:
     - Enable only the plugins that users should be able to add from the UI.
     - Disable plugins that are experimental, irrelevant, or internal-only.
   - This restriction only affects plugins that users can **create from the UI**; any plugins already present in the published layout remain available.

6. **Choose the output location**
   - Select where the published project should be saved (for example, a projects directory that will later be packaged with your application).
   - Confirm the file name and location.

7. **Publish**
   - Start the publishing process.
   - Once it completes, you will have a **published project artifact** that can be included in your ManiVault-based application or distributed to users as part of a viewer.

---

### Using a published project in an application

After publishing, the resulting project is typically:

- **Bundled with an application/viewer**, so that:
  - The viewer opens directly into the published project at startup, or
  - The project appears in a list of available projects on the start page.

- **Treated as read-only**:
  - Users can explore, filter, zoom, and interact, but they cannot overwrite or fundamentally change the underlying published configuration.
  - ~~Depending on your application, users may still be able to **save their own copies** or **derived projects** separately, without modifying the original published project.~~

- **Optionally restricted in terms of new plugins**:
  - Users may be prevented from adding new plugin instances from the UI, depending on how you configured plugin limits during publishing.
  - Plugins that are already part of the published layout continue to function as normal.

How exactly a published project is discovered and presented (start page entries, menu items, etc.) is determined by your application’s configuration (for example, via project DSNs or app-specific configuration files).

---

### Summary

- A **published project** is a **read-only, baked** variant of a regular project, primarily used in **tailor-made applications**.
- Publishing lets you fix:
  - The **view layout**,
  - The **positions of view plugins**,
  - And **which additional plugins users can add later from the UI**.
- This creates a controlled, reproducible viewing experience for end users.
- In future versions, more fine-grained control will be added to further customize how a published project is presented in the UI.
