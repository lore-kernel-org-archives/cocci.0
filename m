Received: from mail2-relais-roc.national.inria.fr (mail2-relais-roc.national.inria.fr [192.134.164.83])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E9F5606A31F
	for <cocci@archiver.kernel.org>; Tue, 15 Dec 2026 09:09:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=inria.fr header.i=@inria.fr header.a=rsa-sha256 header.s=dc header.b=pVn/BEYC
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=inria.fr; s=dc;
  h=from:to:cc:date:message-id:mime-version:
   content-transfer-encoding:subject:reply-to:sender:list-id:
   list-help:list-subscribe:list-unsubscribe:list-post:
   list-owner:list-archive;
  bh=Y8D5A0pAR5XxUhn0RI+qTUaoYCRsuAYuzP1rYYV31mE=;
  b=pVn/BEYCwtELF9tEKAghEVuDN51zY2mLoz8UbKddq5rB/+Poqp1m2aUc
   Z06GZkFPnD7I1S5Y1X0j+OYv1FPYAYHrZOJEnMHXfMTcMHiABTqDsAl7y
   N10YNjwl2uPeoJXhQhi77AYXleJ4ndrmbedmZWn9sIf8mICYjyYVihqpC
   A=;
X-CSE-ConnectionGUID: KR3yooJWSYOYm/uMJa9dfg==
X-CSE-MsgGUID: 6+74CAdBQ9mR5y37E9cMyw==
Authentication-Results: mail2-relais-roc.national.inria.fr; dkim=none (message not signed) header.i=none; spf=Pass smtp.mailfrom=cocci-owner@inria.fr; spf=None smtp.helo=postmaster@prod-sympa-app.inria.fr
Received-SPF: Pass (mail2-relais-roc.national.inria.fr: domain of
  cocci-owner@inria.fr designates 128.93.162.27 as permitted
  sender) identity=mailfrom; client-ip=128.93.162.27;
  receiver=mail2-relais-roc.national.inria.fr;
  envelope-from="cocci-owner@inria.fr";
  x-sender="cocci-owner@inria.fr"; x-conformance=spf_only;
  x-record-type="v=spf1"; x-record-text="v=spf1
  ip4:128.93.142.0/24 ip4:192.134.164.0/24 ip4:128.93.162.160
  ip4:128.93.162.3 ip4:128.93.162.88 ip4:128.93.162.27 mx ~all"
Received-SPF: None (mail2-relais-roc.national.inria.fr: no sender
  authenticity information available from domain of
  postmaster@prod-sympa-app.inria.fr) identity=helo;
  client-ip=128.93.162.27;
  receiver=mail2-relais-roc.national.inria.fr;
  envelope-from="cocci-owner@inria.fr";
  x-sender="postmaster@prod-sympa-app.inria.fr";
  x-conformance=spf_only
X-IronPort-AV: E=Sophos;i="6.29,103,1794870000"; 
   d="scan'208";a="310544150"
Received: from prod-sympa-app.inria.fr ([128.93.162.27])
  by mail2-relais-roc.national.inria.fr with ESMTP; 15 Dec 2026 10:09:10 +0100
Received: by prod-sympa-app.inria.fr (Postfix, from userid 990)
	id 96A8A818F0; Tue, 15 Dec 2026 10:09:10 +0100 (CET)
Received: from mail2-relais-roc.national.inria.fr (mail2-relais-roc.national.inria.fr [192.134.164.83])
	by prod-sympa-app.inria.fr (Postfix) with ESMTP id E3D24813AF
	for <cocci@sympa.inria.fr>; Tue, 15 Dec 2026 08:18:09 +0100 (CET)
X-CSE-ConnectionGUID: ZzWv54FvQOiFYQ+FTLeHWQ==
X-CSE-MsgGUID: UWQ7vnF0R8CyUVfc27QBew==
IronPort-SDR: 6b20e9b1_RztX4uOOruS38xkamE+OEMC69x4qVa35Z/zvu03YjlMWFVj
 hkVN6I5WfG7zvsyEDGg6NPRlEQxhFPguGd2XkHg==
X-ThreatScanner-Verdict: Negative
X-IPAS-Result: =?us-ascii?q?A0G7AQDC6CBrhbaaTQ1aDhABAQsSDIIFC4JBgWwzBwhJj?=
 =?us-ascii?q?VSIehaSOItegT89Ag8BAwFbAQIEAQEBAgSEfo4nAh8GAQQwCQ4BAgQDAgMBA?=
 =?us-ascii?q?QEBAQEBAQEBAQsBAQEEAQEBAgEBAgQDAQEBAQIQAQEBAUBJhk8NjBOBLFENS?=
 =?us-ascii?q?AEBAQEBAQEBAQEBAQEBAQEBAQEBAQEBARECDV4BIRUhAQ0BAS4JAYE9EoMCg?=
 =?us-ascii?q?iMHSwYCqWEBh1YBAQKMR4EBggwBAQbcNYFpAgkUAYE4jWlcGoMcaYEhFQEFg?=
 =?us-ascii?q?QaBB4EVNYM1hFiGMYMymkpIgR4DWSwBVRMNCgsHBYE1MwMgCgsSEhgVAhQdE?=
 =?us-ascii?q?g8EFjIdcAwnEikPCIEHGwYFgRxzK4ESgQNbgSsmXQEhgQaBdQKCUIIAAgFGQ?=
 =?us-ascii?q?Q4HRVMJJUMSRyQiCBIJARMaLAqBGjU8CSY/FQxnCxoFYQgCDQxyORAwHCQvB?=
 =?us-ascii?q?RcmPBsHgQwnHBsXDgIoBhUhC4EJGgUHbQcXJwcYDUgRLDcGDxlCbgeVSIMeA?=
 =?us-ascii?q?QGBDXIrHxCkYIIhoRGELaFhGjMaqlmZCCOkBjeEOYIaOoFcMxMPGxWDIlADG?=
 =?us-ascii?q?Q+OIhmDaY80vlokNT0CBwIHDgMLhUQBAYxWgU4BAQ?=
IronPort-PHdr: A9a23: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
IronPort-Data: A9a23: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
 E4bn1ew3l0=
IronPort-HdrOrdr: A9a23:TNi97a6W0giFJwKwbQPXwMzXdLJyesId70hD6qm+c3Jom6uj5q
 STdJZy73XJYVMqNU3I9urhBEDtex/hHP1OkOws1NWZLWrbUQKTRekI0WKI+Vzd8kPFmdK1rZ
 0QEZSWEOeAa2SSk/yKhzWFLw==
X-Talos-CUID: =?us-ascii?q?9a23=3A2V17xmhx3/gGKl4MPZ8t5hdaWjJuQG/i0iqMDVG?=
 =?us-ascii?q?BLmdHeYTWZ2O09YNbqp87?=
X-Talos-MUID: 9a23:1VLvVAhRVeabTykqiVwMKsMpCfhRvLqoJhg3wb4XhveKPnYvAh2Qk2Hi
X-IronPort-Anti-Spam-Filtered: true
X-IronPort-AV: E=Sophos;i="6.29,102,1794870000"; 
   d="scan'208";a="310517116"
X-IronPort-Outbreak-Status: No, level 0, Unknown - Unknown
X-MGA-submission: =?us-ascii?q?MDHZASzpTRlUkwiItXTljQxptFaX2B1oqf1kgC?=
 =?us-ascii?q?Lf/60MOG+GAQ7bqQhBEIgRbkj1uTU169LYG54/QZzKYgRrSUf+qUloUg?=
 =?us-ascii?q?466fU7Gzl1x9WfUAMtmpaNg4iut4qIDTfK/gJDc+I2nGqAv9NJqZ+vTH?=
 =?us-ascii?q?aGgNsxpoHTmtnNpmB25lRzvQ=3D=3D?=
Received: from linux.microsoft.com ([13.77.154.182])
  by mail2-smtp-roc.national.inria.fr with ESMTP; 15 Dec 2026 08:18:09 +0100
Received: from linuxonhyperv3.guj3yctzbm1etfxqx2vob5hsef.xx.internal.cloudapp.net (linux.microsoft.com [13.77.154.182])
	by linux.microsoft.com (Postfix) with ESMTPSA id 6E90320B716B;
	Mon, 14 Dec 2026 23:18:01 -0800 (PST)
DKIM-Filter: OpenDKIM Filter v2.11.0 linux.microsoft.com 6E90320B716B
From: Prasanna Kumar T S M <ptsm@linux.microsoft.com>
To: ptsm@linux.microsoft.com,
	linux-kernel@vger.kernel.org,
	cocci@inria.fr,
	nicolas.palix@imag.fr,
	Julia.Lawall@inria.fr,
	srivatsa@csail.mit.edu
Cc: tglx@kernel.org,
	peterz@infradead.org
Date: Mon, 14 Dec 2026 23:18:01 -0800
Message-ID: <20261215071801.2139537-1-ptsm@linux.microsoft.com>
X-Mailer: git-send-email 2.43.7
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Validation-by: victor.gambier@inria.fr
Subject: [cocci] [PATCH v2] scripts/coccinelle: add check for cpuhp state
 name suffixes
Reply-To: Prasanna Kumar T S M <ptsm@linux.microsoft.com>
X-Loop: cocci@inria.fr
X-Sequence: 3844
Precedence: list
Precedence: bulk
Sender: cocci-request@inria.fr
X-no-archive: yes
List-Id: <cocci.inria.fr>
List-Help: <https://sympa.inria.fr/sympa/help>, <mailto:sympa_inria@inria.fr?subject=HELP>
List-Subscribe: <https://sympa.inria.fr/sympa/subscribe/cocci>, <mailto:sympa_inria@inria.fr?subject=SUB%20cocci>
List-Post: <mailto:cocci@inria.fr>
List-Owner: <mailto:cocci-request@inria.fr>
List-Archive: <https://sympa.inria.fr/sympa/arc/cocci>
Archived-At: <https://sympa.inria.fr/sympa/msg/cocci/2026-12/v4kjKO9whaAmq4R-uLgA9A>
X-Spam-Status: No, score=-17.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1

CPU hotplug state names passed to cpuhp_setup_state*() are exposed via
/sys/devices/system/cpu/hotplug/states. Several callers pass phase
suffixes that do not match the cpuhp_state phase they register under.

Add a Coccinelle report-mode script to flag mismatches between the
registered enum cpuhp_state and the state name suffix.

There are several cpuhp_setup_state*() callers intentionally use
descriptive names (such as scs:scs_cache or x86/splitlock) without a
:<phase> suffix. Flagging every name that lacks a phase suffix produces
false-positive noise in make coccicheck. So restrict the check to names
that end with a known phase suffix that conflicts with the registered
cpuhp_state.

Signed-off-by: Prasanna Kumar T S M <ptsm@linux.microsoft.com>
---
Changes in v2:
1. Expanded the function names instead of using regexp. With this
change, the script completes in ~14 seconds while v1 took ~13 minutes in
my setup.
2. Suffix ":offline" is also accepted when teardown callback is
available and startup is not available.

 scripts/coccinelle/api/cpuhp_state_name.cocci | 78 +++++++++++++++++++
 1 file changed, 78 insertions(+)
 create mode 100644 scripts/coccinelle/api/cpuhp_state_name.cocci

diff --git a/scripts/coccinelle/api/cpuhp_state_name.cocci b/scripts/coccinelle/api/cpuhp_state_name.cocci
new file mode 100644
index 000000000000..82d6d4c614d7
--- /dev/null
+++ b/scripts/coccinelle/api/cpuhp_state_name.cocci
@@ -0,0 +1,78 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/// Check that CPU hotplug state names match their cpuhp_state phase.
+//
+// Confidence: Medium
+// Options: --no-includes
+
+virtual report
+
+@r@
+expression state, label, invoke, startup, teardown, multi;
+position p;
+@@
+(
+  cpuhp_setup_state@p(state, label, startup, teardown)
+|
+  cpuhp_setup_state_cpuslocked@p(state, label, startup, teardown)
+|
+  cpuhp_setup_state_nocalls@p(state, label, startup, teardown)
+|
+  cpuhp_setup_state_nocalls_cpuslocked@p(state, label, startup, teardown)
+|
+  cpuhp_setup_state_multi@p(state, label, startup, teardown)
+|
+  __cpuhp_setup_state@p(state, label, invoke, startup, teardown, multi)
+|
+  __cpuhp_setup_state_cpuslocked@p(state, label, invoke, startup, teardown, multi)
+)
+
+@script:python depends on report@
+state << r.state;
+label << r.label;
+startup << r.startup;
+teardown << r.teardown;
+p << r.p;
+@@
+PHASE_SUFFIXES = (
+    ":prepare",
+    ":dead",
+    ":starting",
+    ":dying",
+    ":online",
+    ":offline",
+    ":predown",
+)
+
+s = state.strip()
+n = label.strip()
+if n.startswith('"') and n.endswith('"'):
+    n = n[1:-1]
+    expected = None
+    if s.endswith(("_PREPARE", "_PREP")):
+        expected = (":prepare",)
+    elif s == "CPUHP_BP_PREPARE_DYN":
+        su = startup.strip()
+        td = teardown.strip()
+        if su == "NULL" and td != "NULL":
+            expected = (":dead",)
+        elif su != "NULL":
+            expected = (":prepare",)
+        else:
+            expected = (":prepare", ":dead")
+    elif s.endswith("_DEAD"):
+        expected = (":dead",)
+    elif s.endswith("_STARTING"):
+        expected = (":starting",)
+    elif s.endswith("_DYING"):
+        expected = (":dying",)
+    elif s.endswith("_ONLINE") or s == "CPUHP_AP_ONLINE_DYN":
+        su = startup.strip()
+        td = teardown.strip()
+        if su == "NULL" and td != "NULL":
+            expected = (":offline", ":online")
+        else:
+            expected = (":online",)
+
+    if expected and n.endswith(PHASE_SUFFIXES) and not n.endswith(expected):
+        coccilib.report.print_report(p[0],
+            f"WARNING: cpuhp state {s} uses name \"{n}\" (expected suffix {expected})")
-- 
2.49.0

