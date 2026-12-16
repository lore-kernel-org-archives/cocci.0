Received: from mail2-relais-roc.national.inria.fr (mail2-relais-roc.national.inria.fr [192.134.164.83])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0ADF606A31D
	for <cocci@archiver.kernel.org>; Thu, 17 Dec 2026 16:14:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=inria.fr header.i=@inria.fr header.a=rsa-sha256 header.s=dc header.b=JrrRzKGy
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=inria.fr; s=dc;
  h=from:to:cc:date:message-id:mime-version:
   content-transfer-encoding:subject:reply-to:sender:list-id:
   list-help:list-subscribe:list-unsubscribe:list-post:
   list-owner:list-archive;
  bh=7oACeZL3y/9l5yuE7cC+P+SbFpZlLU7FK43e7L3+0aI=;
  b=JrrRzKGyz2X1+/59GCItaMgMTvl8atOswvTP7URrAXceCZ0OQilEueUs
   kdwYH+/MveUyfLLPFJuvVvMYGWng6dc8oQ3QUDjUxYlUWXEJ9ObpNXASs
   v8kr1KHYKS7rS1WjVzAzIHV2q5ExWXSv2qJQ46VdsdOib5iOeZHI635aQ
   E=;
X-CSE-ConnectionGUID: qGpI7ztZSZ65QBIxlYtoVw==
X-CSE-MsgGUID: 6gi/KPWxQaqdO1yfDSl/uA==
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
X-IronPort-AV: E=Sophos;i="6.29,107,1794870000"; 
   d="scan'208";a="311057859"
Received: from prod-sympa-app.inria.fr ([128.93.162.27])
  by mail2-relais-roc.national.inria.fr with ESMTP; 17 Dec 2026 17:14:21 +0100
Received: by prod-sympa-app.inria.fr (Postfix, from userid 990)
	id C103682A47; Thu, 17 Dec 2026 17:14:20 +0100 (CET)
Received: from mail2-relais-roc.national.inria.fr (mail2-relais-roc.national.inria.fr [192.134.164.83])
	by prod-sympa-app.inria.fr (Postfix) with ESMTP id 36A8781394
	for <cocci@sympa.inria.fr>; Wed, 16 Dec 2026 10:30:20 +0100 (CET)
X-CSE-ConnectionGUID: u9VLEh7BQTyZmwTmFLvpNA==
X-CSE-MsgGUID: EAQjCrPeRlWp28ROEbvuhw==
IronPort-SDR: 6b225a2b_i7ITLgz8tKp6HMvoeliAxQPYgJ6DzlieZKRZagW1qVTwOq+
 dGUybO2i64L3lnUOxuHWN1uoJ+HQoMgPK4ntj0w==
X-ThreatScanner-Verdict: Negative
X-IPAS-Result: =?us-ascii?q?A0HpAADFWCJrhf4EaaxaglmCQRaBVjMEC0mNVKcmgXwCD?=
 =?us-ascii?q?wEDAQ1RBAEBAQIEhH6OKAIeBwEEMAkOAQIEAwIDAQEBAQEBAQEBAQELAQEBB?=
 =?us-ascii?q?AEBAQIBAQIEAwEBAQECEAEBAQFASYZPDYwaAYEkgSYBAQEBAQEBAQEBAQEdA?=
 =?us-ascii?q?g2BADYBDQEBLgkBL4ENARKDAoIjB0sDvjyBAYIMAQEG3DWBaAECCRQBgTiFQ?=
 =?us-ascii?q?jKHdW0JhAaBIRuCDYEVMoJJb4QKToYxgiZ6Eo5fi3BIgR4DWSwBVRMNCgsHB?=
 =?us-ascii?q?WBVMwMgCgsSEhgVAhQvDwQWMh1wDCcSKReBBxsGBYEccyuBEoEDW4ErJl0BI?=
 =?us-ascii?q?YEGgXUCglCCAAIBRkEOB0VTCSVDEkckIggSCQETGiwKgRo1PAkmPxUMZwsaB?=
 =?us-ascii?q?WEIAg0McjkQMBwkLwUXJjwbB4EMJxwbFw4CKAYVIQuBCRoFB20HFycQGA1IE?=
 =?us-ascii?q?Sw3Bg8ZBD5uB5VPgx+BDoJAKZMks1GELYFpoBIzgUuCOZNQkx8uh12QfSOCN?=
 =?us-ascii?q?qFFQoRrgWg6gVx9CIMiUAMZD447iHyKKgG+fUQ1PQIHAgcOAwuRaDSBTgEB?=
IronPort-PHdr: A9a23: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
 1Tqpg==
IronPort-Data: A9a23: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
 IT+eYyIrIxXh6I8/QaMtkO5wC0kgQ4=
IronPort-HdrOrdr: A9a23:VBg3t67pVLolSsXI5gPXwNvXdLJyesId70hD6qm+c3Jom6uj5q
 STdZEguCMc5wxwZJhNo7y90cq7MBbhHPxOkOos1N6ZNWGM0ldAR7sC0WKN+VLd8lXFh4xg6Z
 s=
X-Talos-CUID: 9a23:wyGNc2BSg1kjgDv6EzQ2ymo5Gp8PS0HM/nLPH0qWLXhxbpTAHA==
X-Talos-MUID: 9a23:LuR8PAhY8IcTcVVdqsUbh8MpGe5R4Y+0ME03laoe4Zm+EgF6JSqdk2Hi
X-IronPort-Anti-Spam-Filtered: true
X-IronPort-AV: E=Sophos;i="6.29,106,1794870000"; 
   d="scan'208";a="310764516"
X-IronPort-Outbreak-Status: No, level 0, Unknown - Unknown
X-MGA-submission: =?us-ascii?q?MDGJLCjDqq994flBx+juRu8NyHoa3hNohUJ0R3?=
 =?us-ascii?q?YwshNPC2VZzlwvMf2ALfN8q/je8WyoCDyxD1NffgC0plZ6txB5hjJX2S?=
 =?us-ascii?q?5grc0saRFOx0wpq2RiNLrPBjTB+QrXmTwFxF+XpnOy629E/6s21/vtVO?=
 =?us-ascii?q?CeeIv0G5GE/pEVV03mvsjk8A=3D=3D?=
Received: from tor.source.kernel.org ([172.105.4.254])
  by mail2-smtp-roc.national.inria.fr with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 10:30:19 +0100
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 4C75661F4D;
	Wed, 16 Dec 2026 09:30:17 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F2CC11F01565;
	Wed, 16 Dec 2026 09:30:14 +0000 (UTC)
From: Geert Uytterhoeven <geert@kernel.org>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Julia Lawall <Julia.Lawall@inria.fr>,
	Nicolas Palix <nicolas.palix@imag.fr>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>
Cc: linux-serial@vger.kernel.org,
	cocci@inria.fr,
	Geert Uytterhoeven <geert+renesas@glider.be>,
	Krzysztof Kozlowski <krzysztof.kozlowski@linaro.org>,
	Julia Lawall <julia.lawall@inria.fr>
Date: Wed, 16 Dec 2026 10:30:10 +0100
Message-ID: <45edf46990f2a355148692a08fbb2449bbb30dc6.1797413242.git.geert+renesas@glider.be>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Validation-by: victor.gambier@inria.fr
Subject: [cocci] [PATCH v2] coccinelle: of_table: Update Keywords for SPI
 device ID tables
Reply-To: Geert Uytterhoeven <geert@kernel.org>
X-Loop: cocci@inria.fr
X-Sequence: 3845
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
Archived-At: <https://sympa.inria.fr/sympa/msg/cocci/2026-12/rnZfn7vYVref2XUvL0cPXg>
X-Spam-Status: No, score=-17.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Geert Uytterhoeven <geert+renesas@glider.be>

When adding support for SPI device ID tables, the keywords in the header
were not updated.

Fixes: 347b564599fb01d8 ("coccinelle: of_table: handle SPI device ID tables")
Signed-off-by: Geert Uytterhoeven <geert+renesas@glider.be>
Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@linaro.org>
Reviewed-by: Julia Lawall <julia.lawall@inria.fr>
---
Against tty-next, as that tree added a new table.

v2:
  - Add Reviewed-by,
  - Rebase on top of commit d3b245616fff48f2 ("serdev: handle devices
    without an ACPI or device tree node") in tty-next.
---
 scripts/coccinelle/misc/of_table.cocci | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/scripts/coccinelle/misc/of_table.cocci b/scripts/coccinelle/misc/of_table.cocci
index 63b2d378e7c27aa2..8df7b78aca03b625 100644
--- a/scripts/coccinelle/misc/of_table.cocci
+++ b/scripts/coccinelle/misc/of_table.cocci
@@ -1,7 +1,7 @@
 // SPDX-License-Identifier: GPL-2.0
 /// Make sure (of/i2c/platform/serdev/spi)_device_id tables are NULL terminated
 //
-// Keywords: of_table i2c_table platform_table serdev_table
+// Keywords: of_table i2c_table platform_table serdev_table spi_table
 // Confidence: Medium
 // Options: --include-headers
 
-- 
2.43.0

