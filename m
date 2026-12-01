Received: from mail2-relais-roc.national.inria.fr (mail2-relais-roc.national.inria.fr [192.134.164.83])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2E7F606A31D
	for <cocci@archiver.kernel.org>; Mon,  7 Dec 2026 09:35:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=inria.fr header.i=@inria.fr header.a=rsa-sha256 header.s=dc header.b=RIZoqOLu
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=inria.fr; s=dc;
  h=message-id:date:mime-version:from:to:cc:references:
   in-reply-to:content-transfer-encoding:subject:reply-to:
   sender:list-id:list-help:list-subscribe:list-unsubscribe:
   list-post:list-owner:list-archive;
  bh=EDafBYPt5vpnN9NufbQNP7XLtXmKBU+gjefQwtLlnPk=;
  b=RIZoqOLuD0LiFfhBj9RXePiSukHchK+ZKei96u2cNFguIn5hm/vR0Qvo
   LwrJzBI3eM+eceBBBAZ/qnRwAUnrmKLf7dJMWJBjtIb9jR2PM96B3FD5g
   W/jb1XO8tK9af1btd+NlLkY6uG/PDifma+Dye4bEErEwLYBt+6mnKVBJ3
   k=;
X-CSE-ConnectionGUID: oX0JYi0zSiai80GgU6CyeA==
X-CSE-MsgGUID: EwuGaUjqQ66nS0vqVKmjJw==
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
X-IronPort-AV: E=Sophos;i="6.29,83,1794870000"; 
   d="scan'208";a="309219436"
Received: from prod-sympa-app.inria.fr ([128.93.162.27])
  by mail2-relais-roc.national.inria.fr with ESMTP; 07 Dec 2026 10:35:23 +0100
Received: by prod-sympa-app.inria.fr (Postfix, from userid 990)
	id 1F05281B1A; Mon,  7 Dec 2026 10:35:23 +0100 (CET)
Received: from mail2-relais-roc.national.inria.fr (mail2-relais-roc.national.inria.fr [192.134.164.83])
	by prod-sympa-app.inria.fr (Postfix) with ESMTP id E56A582F87
	for <cocci@sympa.inria.fr>; Tue,  1 Dec 2026 13:00:29 +0100 (CET)
X-CSE-ConnectionGUID: emlGcMSqSsSnLWyZwxHjXA==
X-CSE-MsgGUID: tuzaXz8HRnq4pogZOYL56A==
IronPort-SDR: 6b0eb6df_2XHPj6cKMxIwwPYXhAPWsyFk0L3HubZy82pDRQkyggNRm7k
 F9M6dhYK6v5bVYf5F+D7JKR1nYeaFPZJIRytSEA==
X-ThreatScanner-Verdict: Negative
X-IPAS-Result: =?us-ascii?q?A0GvBAC/tQ5rgAwR49RaHQEBAQEJARIBBQUBghACgj+Ba?=
 =?us-ascii?q?zQEC0mEWI9TgXQwi3mHWYkCg1ECDwEDAQ1OAQIEAQEBAgSCC4JzAo4kAh4HA?=
 =?us-ascii?q?QQ1BQ0BAgQDAgMBAQEBAQEBAQEBAQsBAQEEAQEBAgEBAgQDAQEBAQIQAQE7B?=
 =?us-ascii?q?w47hk8NjBOBLIEmAQEBAQEBAQEBAQEBHQJHRAEBAQIBIx0BAREmAQQLCxoCG?=
 =?us-ascii?q?A4CAlYHFAEBgn6CIwEGEAEDECcHuxeBMoEBggwBAQaCa9gAHywiXYFrCRWBC?=
 =?us-ascii?q?i4BhXOCbgGGNYRDJw+BVUSBPAuCej6EQ00vgmCCaoImgQyCUZZVUngcA1ksA?=
 =?us-ascii?q?VUTFwsHBYElEDMDKi8UGSNLBS0dcAwnEikXER5YGwYFEiAqQENbgRKBA1uBK?=
 =?us-ascii?q?yZdAQIfRC0VgXYCglGBIwJbAgFGQQ4HRVMJJUMSRyQiCBIJARMaLAqBGjU8C?=
 =?us-ascii?q?SYEOxUMWwwLGgUaRwgCCwIMcigREBMdHCQvBRcmPBsHgQwnHRsXDgIoBhUhC?=
 =?us-ascii?q?25tPTcGBAsZBD2VKoQtglzGTTQHgjmBa4FoDJ9vBhMvg3GTYxCTD5kII6kjg?=
 =?us-ascii?q?gAigVwzGiSDNlADGQ+OIoQ1zghGMj8HAgcPAoVPAQGMVoFMAQE?=
IronPort-PHdr: A9a23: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
IronPort-Data: A9a23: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
IronPort-HdrOrdr: A9a23:sPkZgKEELc1w2NjqpLqE38eALOsnbusQ8zAXPhhKOHhom7+j5q
 eTdZUgpGTJYVkqOE3I9ersBEDEewK4yXcX2/hqAV7BZniEhILAFugLhuHfKn/bak/DH4Vmup
 uIBpIeNDSGNzZHZKjBjDVQWOxQpuVvuJrY/Ns24U0dNT1XVw==
X-Talos-CUID: =?us-ascii?q?9a23=3ALDfWO2pgdgpLMs2J2xv1AC/mUc0gdlLW6UzJGFS?=
 =?us-ascii?q?DD0JWWY+KWX+SyIoxxg=3D=3D?=
X-Talos-MUID: 9a23:15bkRgkH+X9JuH+U7O4pdnp+KdVh07b+KHoLiMkevMa2Eh1UZmm02WE=
X-IronPort-Anti-Spam-Filtered: true
X-IronPort-AV: E=Sophos;i="6.27,244,1787004000"; 
   d="scan'208";a="308262331"
X-IronPort-Outbreak-Status: No, level 0, Unknown - Unknown
X-MGA-submission: =?us-ascii?q?MDEz4kpUwm+CQPU0femKEQdLN/Upr60OAhWMdA?=
 =?us-ascii?q?uWLpP/4wV6gYnzpIHk7FEQEz/ovlfOhsZASgri9WcDgtF7uxdIE+N5Qi?=
 =?us-ascii?q?c9wtX7CylUl1pgBgajFcEJKJ8XNFqG+xP206w9fzR+tTYQu0m8YsqZm6?=
 =?us-ascii?q?QDZ8Q6B9zf5rqwpMY0ml2NbQ=3D=3D?=
Received: from mout.web.de ([212.227.17.12])
  by mail2-smtp-roc.national.inria.fr with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Dec 2026 13:00:30 +0100
DKIM2-Signature:  i=1; m=1; t=1796126428;
 mf=PE1hcmt1cy5FbGZyaW5nQHdlYi5kZT4=;
 rt=PGNvY2NpQGlucmlhLmZyPg==;
 d=web.de;
 s=s29768273:rsa-sha256:EOdXjof2xq162HvSXXYUd97jVYwN
   3TI4UyfbJNK7jIAhhU5HoJoRkyur2d4rUZUwaCwmwPVVx04/TQmRi4E+78uS6eqH2txwCuOhjqZ
   WJVwShmUQqsxPC48Qda0yfxTQeYmqZKbVW9i1a1+6/yvH7wroYtl1yYnu0O8iQ8PoUVJ2IuaH5o
   S8Kvb3v1RzJM15cJg6KNsoZwV3Wem4n+9lm6eR4TMHGb72GT8bFHgjiCiWAmtx3LDudGeKr6FXv
   mzOytole9YbMDAh+B8OktLU9x9R5x52KljtjlrUboF4ZeUNs1odsu5jnihe70ZNBKf2BYIgBzbB
   17AMSQOzDcu+Kg==;
Message-Instance:  m=1;
 h=sha256:
   Hy6TDqshzbB59f3g2iB0EVUWAnaeX15ahqM07GA94TM=:
   EDafBYPt5vpnN9NufbQNP7XLtXmKBU+gjefQwtLlnPk=,
  sha512:
   MXBUbXe2DjNazr+2EGkKSlC2CHawtVzcYuYCKnoFaNceF9gQkwLARsWLIkdfobEoWUIvfobg+YoSMtX78KtQ2A==:
   lDSRQYTyDXWJpWXso0gi6RaILiPJ9zxo7HxQU8+fg2Ab7FczGo7a0fYRiKhI46k6x8B2YCLLCgn39zsVPGTY4Q==;
X-UI-Sender-Class: 814a7b36-bfc1-4dae-8640-3722d8ec6cd6
Received: from client.hidden.invalid by smtp.web.de (mrweb105
 [213.165.67.124]) with ESMTPSA (Nemesis) id 1MyNwk-1yQB042fwy-00vc58; Tue, 01
 Dec 2026 13:00:28 +0100
Message-ID: <31f114eb-f7bc-4160-bf05-3229980c951f@web.de>
Date: Tue, 1 Dec 2026 13:00:17 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: Markus Elfring <Markus.Elfring@web.de>
To: cocci@inria.fr, tools@kernel.org, kernel-janitors@vger.kernel.org
Cc: LKML <linux-kernel@vger.kernel.org>
References: <214cdbae-b798-4ea4-8c1e-9eabdfd1663a@web.de>
Content-Language: en-GB, de-DE
In-Reply-To: <214cdbae-b798-4ea4-8c1e-9eabdfd1663a@web.de>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:aED/6hrTmIVmuUta3OrjUfeliAzfUQPeUBi0/PYoOemUcyni/U9
 uGwdNRRB0obXjVDY/kKGDrNEdSqIhWSRW7UrQrmJ9Kv6lml8lJ2HfKfiDOXY09Fa3MUJqb2
 RBbAQC5hoBvemv6oQaqB+0LZVcbyahsD4LnwMCVfuXZ8zPD4uxmS5BSnFdwj324o/MVxtev
 h9Wc0w8O0VQL/+FwqP3FQ==
UI-OutboundReport: notjunk:1;M01:P0:gweQYSza4aM=;3vKA04lPWHj8GZDfHYDeaykocIr
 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
X-Validation-by: julia.lawall@inria.fr
Subject: Re: [cocci] [RFC] Detecting unchecked return values (with SmPL)?
Reply-To: Markus Elfring <Markus.Elfring@web.de>
X-Loop: cocci@inria.fr
X-Sequence: 3832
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
Archived-At: <https://sympa.inria.fr/sympa/msg/cocci/2026-12/a7jD-GQ3mqyge_vjw4DyHg>
X-Spam-Status: No, score=-2.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> CWE-252: Unchecked Return Value

How will development interests evolve further if it could be determined al=
so
with the help of another script variant (like the following) for the seman=
tic
patch language that the software =E2=80=9CLinux next-20261130=E2=80=9D con=
tains unchecked
function calls in 24 source files according to a single selected identifie=
r?

@display@
@@
*devm_pm_runtime_enable(...);


How can such information be integrated better into coccicheck script varia=
tions?

Regards,
Markus
