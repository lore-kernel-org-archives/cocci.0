Received: from mail2-relais-roc.national.inria.fr (mail2-relais-roc.national.inria.fr [192.134.164.83])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBB58606A31F
	for <cocci@archiver.kernel.org>; Fri,  1 Jan 2027 06:48:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=inria.fr header.i=@inria.fr header.a=rsa-sha256 header.s=dc header.b=iMe8opt/
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=inria.fr; s=dc;
  h=from:to:cc:date:message-id:mime-version:
   content-transfer-encoding:subject:reply-to:sender:list-id:
   list-help:list-subscribe:list-unsubscribe:list-post:
   list-owner:list-archive;
  bh=cpQ/CdwONQvGBCRS34Hkq1sKm1dNTaNTjV4X+DZcwvk=;
  b=iMe8opt/SfUbwCoyECL2McM6EPL0GH1HEVvagWhNluAsjCZ7WftixHU/
   zRVuy9CykRLNY+/Z/hIYmaF/mpBrkuF5O6/hbDz5N4mmHPh5YuBQpH8FN
   Jq1Zu2NAg7B2u2ZNQzmB4IoMSdcJ7xcTbJDmdowB+kE3vH+S0KOvXXCiI
   Y=;
X-CSE-ConnectionGUID: jfy1yI3/TEK6Yk8WW9H8oA==
X-CSE-MsgGUID: MjI/uqCNR8yr8CspN0BpyQ==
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
X-IronPort-AV: E=Sophos;i="6.29,139,1794870000"; 
   d="scan'208";a="312408907"
Received: from prod-sympa-app.inria.fr ([128.93.162.27])
  by mail2-relais-roc.national.inria.fr with ESMTP; 01 Jan 2027 07:48:07 +0100
Received: by prod-sympa-app.inria.fr (Postfix, from userid 990)
	id BF8928063C; Fri,  1 Jan 2027 07:48:07 +0100 (CET)
Received: from mail3-relais-sop.national.inria.fr (mail3-relais-sop.national.inria.fr [192.134.164.104])
	by prod-sympa-app.inria.fr (Postfix) with ESMTP id 4503F805DF
	for <cocci@sympa.inria.fr>; Fri,  1 Jan 2027 06:47:03 +0100 (CET)
X-CSE-ConnectionGUID: 5xdwyA6iRyuUDCWew4yaDw==
X-CSE-MsgGUID: bl44VAwMSBaza81sFneaZQ==
IronPort-SDR: 6b373dbd_kf27fulL7urjga5LfX1tAPk8yrzjXm54paqyGt7hlHV6yNM
 uck5ehxKpatZAoWLGas24TBqgi8iQyx7ayuundA==
X-URL-LookUp-ScanningError: 1
X-ThreatScanner-Verdict: Negative
X-IPAS-Result: =?us-ascii?q?A0GKAQBvPTdrj05/NsZaglmCQRZ1YTMHCEkElkqYSoVig?=
 =?us-ascii?q?T89AgsBAwENMBICBAEBAQIBA4NqgRSOLQIfBgEEMAkOAQIGBQEBAQELAQEBB?=
 =?us-ascii?q?AEBAQIBAQIEAwEBAQECEAEBAQEBAR4bBUmGTw2LfQEEBwMDAQEMAYEhZAk3A?=
 =?us-ascii?q?gEBAQEBAQEBAQEBAR0CDYEANgENAQE3AYE8ARKDAgGCIgdLAxG6EIEBggwBA?=
 =?us-ascii?q?QaBF90HAQIDBhQBgTgBjWuEfIEhGz+BToR/hAqGf4IRgSGEc5V0SIEeA1ksA?=
 =?us-ascii?q?VUTDQoLBwWBNTMDKgsSEhgVbjIdcAwnEikXgQcbBgWBHIEegRKBA1uBKyZdA?=
 =?us-ascii?q?SGBBoF1AoJQggACAUZBDgdFUwklQxJHJCIIEgkBExosCoEaNTwJJj8VDGcIA?=
 =?us-ascii?q?xoFPwIfCAINDHE5EDAcJC8FFyY8GweBDCccGhYOAiUGEx8LgQAYBQdmBxUnK?=
 =?us-ascii?q?EkNSBEsNwYPGQQ+bgeVboMngQ4sUAREeyiTJpI9oRSELYQFhn2BJJU8TZdik?=
 =?us-ascii?q?xABLodmi2yFCCOLboF6lWduhGuBaDqBXHAVgyJQAxkPjjslg0SFE7V0ODUCO?=
 =?us-ascii?q?wIHAgcOAwuFQz6LZ4ICAQE?=
IronPort-PHdr: A9a23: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
 0oENQ==
IronPort-Data: A9a23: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
 TBdeF2oi31XhaI8/QiMtpKV9NwkUOvT8ggV
IronPort-HdrOrdr: A9a23:5OGsa6r/IUJhXGfRMWkIk2MaV5ojeYIsimQD101hICG9vPb2qy
 nIpoV/6faQslwssR4b+OxoVJPsfZq+z+8W3WByB9eftWDd0QPCEGgI1+XfKlPbdxEXqYZmpM
 NdmtBFeb7NMWQ=
X-Talos-CUID: =?us-ascii?q?9a23=3AtipzimkGOYRHzWs1fDVUsA1YBjHXOSDNwGjBChG?=
 =?us-ascii?q?5M3d0dZG+dlKPpLJtv9U7zg=3D=3D?=
X-Talos-MUID: 9a23:bJ3RSQpFSh2U6yhUHMQezztmaJtWyruLM2oEg5xW4tKqMyF5CQ7I2Q==
X-IronPort-Anti-Spam-Filtered: true
X-IronPort-AV: E=Sophos;i="6.29,139,1794870000"; 
   d="scan'208";a="166817622"
X-IronPort-Outbreak-Status: No, level 0, Unknown - Unknown
X-MGA-submission: =?us-ascii?q?MDFxB+peYhPQGCXszekPYLm9FOPwyHVZdAMiOa?=
 =?us-ascii?q?atCEW2+G1iJ+FOHtyirPtJRHnA9NBplslQOmFD0fK/fTobUmqkKrsOcv?=
 =?us-ascii?q?pOBfpCjYCS+ub9IskBp4cm/EtJO13RfI3bw6fF5jnuq200rkKk83/3ms?=
 =?us-ascii?q?qEO6+Z8MGaAmgonAyzUW9Qqg=3D=3D?=
Received: from out-zbxj-a78.jellyfish.systems ([198.54.127.78])
  by mail3-smtp-sop.national.inria.fr with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Jan 2027 06:46:37 +0100
Received: from localhost.localdomain (unknown [64.118.140.61])
	(using TLSv1.3 with cipher TLS_CHACHA20_POLY1305_SHA256 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA512)
	(No client certificate requested)
	by mail.spacemail.com (Postfix) with ESMTPSA id 4k0t8q0S8bz8sWR;
	Fri, 01 Jan 2027 05:46:18 +0000 (UTC)
From: eltavine <me@eltavine.com>
To: Julia Lawall <Julia.Lawall@inria.fr>,
	Nicolas Palix <nicolas.palix@imag.fr>,
	Marco Elver <elver@google.com>
Cc: Bart Van Assche <bvanassche@acm.org>,
	cocci@inria.fr,
	linux-kernel@vger.kernel.org
Date: Fri,  1 Jan 2027 13:46:16 +0800
Message-ID: <20270101054616.14627-1-me@eltavine.com>
X-Mailer: git-send-email 2.56.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Envelope-From: me@eltavine.com
X-Validation-by: julia.lawall@inria.fr
Subject: [cocci] [PATCH] coccinelle: locks: Handle
 lockdep_assert_held_once() like lockdep_assert_held()
Reply-To: eltavine <me@eltavine.com>
X-Loop: cocci@inria.fr
X-Sequence: 3856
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
Archived-At: <https://sympa.inria.fr/sympa/msg/cocci/2027-01/tSmmP-bdSjMDLKclVWDacg>
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

In include/linux/lockdep.h, both lockdep_assert_held() and
lockdep_assert_held_once() test lockdep_is_held(l) != LOCK_STATE_NOT_HELD,
which succeeds regardless of whether the lock is held exclusively or
shared.

However, missing_must_hold() in scripts/coccinelle/locks/must_hold.cocci
only checks for lockdep_assert_held() when reporting both exclusive and
shared annotation alternatives, letting lockdep_assert_held_once() fall
through to the else branch and report only __must_hold():

Before:
  f() asserts l is held but lacks __must_hold(l)

After:
  f() asserts l is held but lacks __must_hold(l) or __must_hold_shared(l)

Suggesting only __must_hold() for lockdep_assert_held_once() can mislead
developers into annotating shared-lock paths as exclusive, causing
context analysis warnings in callers. It also produces inconsistent
diagnostics alongside lockdep_assert_held() on the same lock (e.g.,
_mpam_read_partsel_reg() vs mpam_msc_read_idr() in
drivers/resctrl/mpam_devices.c).

Handle lockdep_assert_held_once() in the same branch as
lockdep_assert_held(), consistent with the design principle discussed
during the original review of must_hold.cocci.

Fixes: 88e55a447038 ("coccinelle: locks: Add must_hold.cocci")
Link: https://lore.kernel.org/591a87fb-042e-417c-b9bd-32e3b9cb645f@acm.org/
Signed-off-by: eltavine <me@eltavine.com>
---
 scripts/coccinelle/locks/must_hold.cocci | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/scripts/coccinelle/locks/must_hold.cocci b/scripts/coccinelle/locks/must_hold.cocci
index a393d229d2..db515670c1 100644
--- a/scripts/coccinelle/locks/must_hold.cocci
+++ b/scripts/coccinelle/locks/must_hold.cocci
@@ -73,7 +73,7 @@ def missing_must_hold(f, a, E, pf, p):
 
 	if a == 'lockdep_assert_held_read':
 		want = "__must_hold_shared(%s)" % e
-	elif a == 'lockdep_assert_held':
+	elif a in ('lockdep_assert_held', 'lockdep_assert_held_once'):
 		want = "__must_hold(%s) or __must_hold_shared(%s)" % (e, e)
 	else:
 		want = "__must_hold(%s)" % e

base-commit: b9e6e52465c9671bf006314041a9f8fd5277f9b1
-- 
2.43.0

