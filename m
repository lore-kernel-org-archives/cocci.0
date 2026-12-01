Received: from mail2-relais-roc.national.inria.fr (mail2-relais-roc.national.inria.fr [192.134.164.83])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E31C5606A31A
	for <cocci@archiver.kernel.org>; Tue,  1 Dec 2026 08:50:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=inria.fr header.i=@inria.fr header.a=rsa-sha256 header.s=dc header.b=DLWyOxry
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=inria.fr; s=dc;
  h=message-id:date:mime-version:from:to:cc:references:
   in-reply-to:content-transfer-encoding:subject:reply-to:
   sender:list-id:list-help:list-subscribe:list-unsubscribe:
   list-post:list-owner:list-archive;
  bh=zLF/+OFlx0xp0sH9h/INzFpQQVR9GFLSDNiTE3Xlxv8=;
  b=DLWyOxryAo2jQDXfPytDPoRbBX6YNZj1H2bgGLuZAFX4HbGbmHcXSKY+
   arw2xfvLu6GQ0L8dJuud86f2ZZfGjyWCQteVLNenfqsWFhbtfBQ/qYH05
   GRvEOrA3E5Qxbt8mvI8LkCVq8od7Oz+2y8q1x2/LwCNYhVbp//8EVXHR5
   I=;
X-CSE-ConnectionGUID: vU90+6EvSJib8CKg3xFjrw==
X-CSE-MsgGUID: A+qKIvOMRRePPAvPec74LQ==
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
X-IronPort-AV: E=Sophos;i="6.27,244,1787004000"; 
   d="scan'208";a="308202693"
Received: from prod-sympa-app.inria.fr ([128.93.162.27])
  by mail2-relais-roc.national.inria.fr with ESMTP; 01 Dec 2026 09:50:12 +0100
Received: by prod-sympa-app.inria.fr (Postfix, from userid 990)
	id C1C238133D; Tue,  1 Dec 2026 09:50:12 +0100 (CET)
Received: from mail2-relais-roc.national.inria.fr (mail2-relais-roc.national.inria.fr [192.134.164.83])
	by prod-sympa-app.inria.fr (Postfix) with ESMTP id 5195B8133D
	for <cocci@sympa.inria.fr>; Tue,  1 Dec 2026 09:47:04 +0100 (CET)
X-CSE-ConnectionGUID: FeCMHDkHRseA+TG1qmHoAQ==
X-CSE-MsgGUID: hK3QfGcOTWaWVJ1oa87I+g==
IronPort-SDR: 6b0e8988_dypPDCuTlUVgQKFgD15ufgPoSe1Eofonhrh1RkpHc2MK5eY
 XzPtQGSi2ijGgCPf6UJrGhLVpdqoZfINewtkRuQ==
X-ThreatScanner-Verdict: Negative
X-IPAS-Result: =?us-ascii?q?A0EaAwDxiA5rgA4P49RaHQEBAQEJARIBBQUBghCCQYELY?=
 =?us-ascii?q?DQEC0mEWI9TgXQwk1KJAoNRAg8BAwENRAoBAgQBAQECBIR+Ao4kAh4HAQQ0E?=
 =?us-ascii?q?wECBAMCAwEBAQEBAQEBAQEBCwEBAQQBAQECAQECBAMBAQEBAhABATsHDjuGT?=
 =?us-ascii?q?w2ME4EsgSYBAQEBAQEBAQEBAQEdAg06RAEBAQIBIx0BAREmAQQLCxoCGA4CA?=
 =?us-ascii?q?lYHFAEBgn4BgiIBBhABAxAnBw0GuwiBMoEBggwBAQaCa9gAHywiXYFrAwaBH?=
 =?us-ascii?q?y6FdIJuAYY1hEMnD4FVRIE8gwU+gmEEgV5NL4JggmqCJoEMmSZSeBwDWSwBV?=
 =?us-ascii?q?RMXCwcFgSUQMwMqLxQZI0sFLR1wDCcSKRcRHlgbBgUSICpAQ1uBEoEDW4ErJ?=
 =?us-ascii?q?l0BAh9ELRWBdgKCUYEjAlsCAUZBDgdFUwklQxJHJCIIEgkBExosCoEaNTwJJ?=
 =?us-ascii?q?gQ7FQxbDAsaBRpHCAILAgxyKBEQEx0cJC8FFyY8GweBDCcdGxcOAigGFSELb?=
 =?us-ascii?q?m09NwYECxkEPZUqhBk/yH40B4I5gWuBaAyKMJU/BhMvg3EBk2IQkw+ZCCONZ?=
 =?us-ascii?q?5s8gX8jgVwzGiSDNlADGQ+OIoQCM84IRjICATwHAgcPAoVPAQGMVoFMAQE?=
IronPort-PHdr: A9a23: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
IronPort-Data: A9a23:J5b91qq/3La/lN7rY0CxFv1PVVFeBmIBYRIvgKrLsJaIsI4StFCzt
 garIBmCPPaKMWT1fIwnatvnp0MG6pLdzNRqTQA/rCo1Hi0bopacVYWSI27OYx+ff5bJJK5Fx
 5VHO4OYdKjYbVeF+0zzauC5xZVY/fvVLlYpILecYkidfSc9FmF5z04lwLZj6mJRqYDRKxuXv
 t/vqNHoNlag2jplWkoZ8KvrRClH5ZwegxtG+AZhDRx3lAWGzSdMVspGffjZw0bQG+G4IMbqH
 44v85nipgs1zz91Yvu5n7DydFE9Q7K6FWCmlnpMVqG+tQNJryo037xTHKJ0hZB/1l1lN/goo
 Dl8ncTYpTUBZ8Ugq8xEO/VsKBySCIUakFPxCSjm4JbLlyUqRFO3qxlmJBle0YT1YY+bC0kWn
 RATAGllghxuG4taaV90IwVhrp1LESXlAG8Qkl9t5hT5IfUGe4vOaub2yoZB2Rc3r/kbSJ4yZ
 +JBAdZuRBHHfgEJJVodTp4z9AuqriOmKXsC8g3T/PdxujS7IA9ZiNABNPLwc8aJWN4Ts0KWv
 GPA8EzmDxtcONH3JT+tqSr83LeWwHugMG4UPL2brcdkr1a0+lMaNyM0DFyy8aaYyUHrDrqzL
 GRPpnp29vhtnKCxdfH2WBazoVafrxsEUpxRFfc74UeD0MLpDx2xA28ZUnheZdZguMJeqSEWO
 kGhsd7CIBxDs52vUn+0tYu79Cq3GS88FDpXDcMbdjfp9eUPt6kfo3ryojtLFamokpvqFDu2z
 z3iQMkCa1c73JRjO0aTpwuvb9eQSn7hEFZdCuL/AzPN0++BTNT5D7FEEHCChRq6EGpmcrVxl
 CNYy5DFvL9m4WCllSuLR/5FB7zB2stpxAb02AY1d7F4r2rF0yf6Ieh4vmsiTG83aJhsUWGyO
 if751gOjKK/yVPwPceblarrW5xylcAN1L3NCpjpUza5SsEuLVfXrXkwOyZ9HQnFySARrE32A
 r/DGe7EMJrQIf4PIOOeHr9Hj+0Y1WolyHnNRJv26R2i3PDMLDSWULoJeh/GJOww8KrO8k2f/
 sd9Jvm67UxVcNT/RS3Lrq8VD1QBdkYgCb7M9sd4S++kIyhdIl8HNcP/+70aVrZer/xnrduQp
 nCZcW1E+WX7nkzCeFmraGg8SbbBXqRfjHMcPA4KDGaKwXQTRJuV07cafJ4zYIt/3rdR8t9pf
 dY4euGrIPdGehLY8RszMLj/q41eSzq6jFmwLQuIXiMNebx4TQnC+9HfYQrk8hcVPBe3rccTp
 76B1BvRZIgqHiBOLZ/xRqq07lWTuXM9prpDb3HQKIMORHS2oZlYFSPhq9QWfecOEEzn7RmH3
 V+0BRw4m7H8k7Ut+oOUuZHe/pabKMogLE90BGKB0K2XMxPd9W+dwYNtduaEUDTedWHs8pWZe
 uRn4KDgAcIDgWp1ndJwI5RzwYI6wunflbtQ4wBnPXfMNnCAKLdrJFuY1shu6IxJ4JJkujWNZ
 0HewekCZI21O/7kHmUBeysjTOCIjs8PlhfosP8aHUTd5Q1MxoShb3l8BRe2tXFiHONHC799m
 eYFk+wK2jO7kSsvY4qnjDgL1mGiLU4gcqQAt7M8Mb/JkAYb70x4XozZASry/aPXQY5+DWg3E
 BCphY7ppbdV9mzdeVUdSFnP2ut8g8wVmRZolVUtGXWAquDntNQWgiJD1CsRdRtE6ClH38ZYG
 HlZB2csKYqgpz5X1dV+BUayEAR/NTil003WyWpRslbGTkOtB1f/HEdkNcmjpEkmon9hJB5F9
 7SlyUHgYzbgXOf1+gAQAUdFifjSfeZdxz34uvKMPpq6RsEhQD/fnKWRS3ICqELnDeMPlUT3n
 7RW09gqW5LrFxw7gvMdMJab54QyWRrfBW1lQNNdxo0rM1zYWgmP3WmpFxjsVOJLf+fH4G2pO
 fxIf8hvbSmz5AyKjzIcBJMPHYNKoe4U1IICVI/GdW8imJmDnwVtq6PVp3Tfhnd0YtBAkvQdC
 4L2dhCeGDeu3V9Sl2v8rZRHCFGZevgBXhX3h8quwdUKFrUCkeBiSl4z2b2KpEeoMBNr0haXn
 QHbbYrE5rZG5aFzubDzA4N/BwmQAvHiZtSiqQycnYxHUoLSDJ3oqQgQlGjCAy1XGrkgA/JMi
 rWHtY/M7nPv5boZfTjQpMicKvNv+863YetwN/D3Jll8mQ+pepflwzkHylCCBa15qvFvzej5e
 FLgc+q1T8AfZPlFzn4MayR+LQcUO56qUoje/xGCv9a+ITlD9zfYLeGX127jNkBaUS4qB6fQK
 CHJv9SW29QJi7gUWTElAahqDaYtdRWnEeEjesbqvDaVMniwjxnQ8vH+nB4n8nfQBmPCDM/+5
 onfSwPjcAip/pvF18xdr5c4qyh/4KyRWgXsVhl1Fx9KZzGG4KouKOMALdMZB5sSniGaOFQUo
 t3SRDNKNMk/dW0sndbADBDLQQqVQOADUjs8DiJ85FuaMk9aG6vZaIaMNU5cD7NeZTbpiu2qQ
 T3bFrscITDpqqxUqS0vCjBXTAupKj42Bp7FxKwlr/HPPg==
IronPort-HdrOrdr: A9a23:/M1vsaGd4tIRsoIspLqEOseALOsnbusQ8zAXPhhKOHtomszxra
 +TdYcgpHnJYVcqKQwdcL+7Scq9qB/nmKKdpLNhWYtKPzOWxFdATrsSj7cKqgeIc0aVygce79
 YET0EUMrPN5C1B7foSlzPYLz9P+rW6GP/Cv5ag854nd3ASV0gp1XYANu8wKDwJeOFLaKBJb6
 Z0yPA33QadRQ==
X-Talos-CUID: =?us-ascii?q?9a23=3A5EB1/2tl79pl8xgjmAC+Am5N6IsLf1b47FvTA3W?=
 =?us-ascii?q?jBE8qdJLMUFqw/4pdxp8=3D?=
X-Talos-MUID: =?us-ascii?q?9a23=3AEkgREA1Z5iPvm+u6N5vJibINGzUj44f1MU4imrI?=
 =?us-ascii?q?6hMC7Cw4pPD7N0xX0Tdpy?=
X-IronPort-Anti-Spam-Filtered: true
X-IronPort-AV: E=Sophos;i="6.27,244,1787004000"; 
   d="scan'208";a="308201503"
X-IronPort-Outbreak-Status: No, level 0, Unknown - Unknown
X-MGA-submission: =?us-ascii?q?MDGGbu1Iznv5jSJS3QP+R82TjmluFbtgpKPOSm?=
 =?us-ascii?q?0OrE8BHp1GaGT6tHnBFssLb/eqCgf3VilTbyXL+beSOQ5Y++s/5/w5eU?=
 =?us-ascii?q?bZRw3hMSKtQ682wSzWA01L7gVqTa/blhv0NpyteY8NJV3sdJ+ZgMTyvj?=
 =?us-ascii?q?nk+DFPwWtpw3f4oU4s+L+OnA=3D=3D?=
Received: from mout.web.de ([212.227.15.14])
  by mail2-smtp-roc.national.inria.fr with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Dec 2026 09:47:03 +0100
DKIM2-Signature:  i=1; m=1; t=1796114823;
 mf=PE1hcmt1cy5FbGZyaW5nQHdlYi5kZT4=;
 rt=PGNvY2NpQGlucmlhLmZyPg==;
 d=web.de;
 s=s29768273:rsa-sha256:iuZmNgwSvQJQBqr8YmyKrNUBig9U
   3mHtepUhmEugaYDMb1Ycz0vg/RF0czHerp+FIa4/9en2yIV3AeiD574anLAFi/Yws+pMoH9jxut
   jNTKBa/T7f9M72O5cuUtQ1nIoV5BmnTpOL1tl3wMd5RP7v5r8JRkG5D09f+AOZE/aM2NQSADABm
   RyLAL6l34WfZ+A/GxByjAb2EGD/w1370OqiNxiNVQAobkYsfUkaoWzft8t5/Ix3l/36xSUyvUyY
   hcsmoFjJf2h1mm3x77iGL85Vzt4sdSwaWQ7RFebUwkjGmNX23QYwGGj0IU/4HDa6ecn0Eop9G5L
   Dv6ttVorCC4zqQ==;
Message-Instance:  m=1;
 h=sha256:
   M/ks1aVt55ymPUQcT69RFPYzIImIJm3TuYlq12pIrYk=:
   zLF/+OFlx0xp0sH9h/INzFpQQVR9GFLSDNiTE3Xlxv8=,
  sha512:
   nzROzMmdrpzr4NdMOSt/6SZn0D3wUIKK7hHVIKGPkc4VTDtcYuuduVa9hrpbsXFoCnFwqCU/+WVgMISCb08UMA==:
   8DXSDEZWewHymRMaD49WeTXnzGCKDESQX2MZFYluWpVGIyB5RP7rseyxITObvo1YklDO9l9fNhov9uJ6E4hb0g==;
X-UI-Sender-Class: 814a7b36-bfc1-4dae-8640-3722d8ec6cd6
Received: from client.hidden.invalid by smtp.web.de (mrweb005
 [213.165.67.108]) with ESMTPSA (Nemesis) id 1MbkSI-1y3WSI3QPm-00ZwS3; Tue, 01
 Dec 2026 09:46:36 +0100
Message-ID: <616cf74d-9ffd-448c-b869-ce985f06d8b5@web.de>
Date: Tue, 1 Dec 2026 09:46:20 +0100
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
X-Provags-ID: V03:K1:JxENc4venMftKtYEVqzswoeJ1FBtsP0fo7ozsuolCwaV1YelJVh
 aFRRwW6I/pP4Pe4shig4zZxcO6ivjETvpVu2GehRBJhc/KGgrqc1Unr3BgUf1YW34MII7Sg
 piJQBo0QMJMd431zLZ6I9sSF620JZLvu34Ub4ZE7es1tiJt7FTplssn8l57fFcXT05Xsjmy
 tiUAaocfUx6vkY7I1dHMw==
UI-OutboundReport: notjunk:1;M01:P0:90w+A0dMgNM=;mD/8qa1swq3YmDPVvmjpSuu3yMR
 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
X-Validation-by: julia.lawall@inria.fr
Subject: Re: [cocci] [RFC] Detecting unchecked return values (with SmPL)?
Reply-To: Markus Elfring <Markus.Elfring@web.de>
X-Loop: cocci@inria.fr
X-Sequence: 3828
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
Archived-At: <https://sympa.inria.fr/sympa/msg/cocci/2026-12/47h-1Bc2VKK_n88h9TM_bA>
X-Spam-Status: No, score=-2.4 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> CWE-252: Unchecked Return Value

Would it become helpful to add the annotation =E2=80=9C__must_check=E2=80=
=9D to any more programming interfaces?
https://elixir.bootlin.com/linux/v7.4-rc2/source/include/linux/compiler_at=
tributes.h#L374-L377

Would you become overwhelmed by corresponding compilation warnings (or eve=
n error messages)?

Regards,
Markus
