Received: from mail2-relais-roc.national.inria.fr (mail2-relais-roc.national.inria.fr [192.134.164.83])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50B86606A322
	for <cocci@archiver.kernel.org>; Thu, 24 Dec 2026 10:08:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=inria.fr header.i=@inria.fr header.a=rsa-sha256 header.s=dc header.b=gqu/NrUd
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=inria.fr; s=dc;
  h=message-id:date:mime-version:to:cc:references:from:
   in-reply-to:content-transfer-encoding:subject:reply-to:
   sender:list-id:list-help:list-subscribe:list-unsubscribe:
   list-post:list-owner:list-archive;
  bh=SzUwHIdbGwtVuW28W14fcwN03An58Hfudauw4157XqY=;
  b=gqu/NrUdFZ7O4OJH/F7gBHtVAvwVRLI262RmhXsYq+pvrXqviZaXefaK
   cnXgQnZP4VdyJYDt9WqDPcH+/XWjGlkh8p/DYwL7NeG37017bzfiSz7cj
   mnv7kaTmtpE0GJ1685qgbcltsqe89ff0mJVw16QL5h8/JQHr4QZE+tNJn
   I=;
X-CSE-ConnectionGUID: or46YPolSCy7s0AugpkSaQ==
X-CSE-MsgGUID: EBk4Puz0Tq6mAid3zW0UhQ==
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
X-IronPort-AV: E=Sophos;i="6.29,124,1794870000"; 
   d="scan'208";a="311834712"
Received: from prod-sympa-app.inria.fr ([128.93.162.27])
  by mail2-relais-roc.national.inria.fr with ESMTP; 24 Dec 2026 11:08:49 +0100
Received: by prod-sympa-app.inria.fr (Postfix, from userid 990)
	id 86D2B8059E; Thu, 24 Dec 2026 11:08:49 +0100 (CET)
Received: from mail2-relais-roc.national.inria.fr (mail2-relais-roc.national.inria.fr [192.134.164.83])
	by prod-sympa-app.inria.fr (Postfix) with ESMTP id E134081C73
	for <cocci@sympa.inria.fr>; Tue, 22 Dec 2026 18:24:35 +0100 (CET)
X-CSE-ConnectionGUID: 1EFUBM93TE+wtYLS4B4uXA==
X-CSE-MsgGUID: 4R6B7f5hRe+NDuD6LRlLAQ==
IronPort-SDR: 6b2ab253_vuSPFNttuSX6MHdBadguR2WLvE1ri5Y3RM1l9GApuOpmMbH
 rpCh9NMPCITmvT3Hy/cdi3JbtrF6mJ1mFitp1Qg==
X-ThreatScanner-Verdict: Negative
X-IPAS-Result: =?us-ascii?q?A0FiAADPsCprgAQP49RaGgEBAQEBAQEBAQEDAQEBARIBA?=
 =?us-ascii?q?QEBAgIBAQEBghCCQYFrNAQLSYRaj1OBdDCLeYdZiQKDUQILAQMBDUEBAgQBA?=
 =?us-ascii?q?QECBIR0CgKOJwIeBwEENBMBAgYFAQEBAQsBAQEEAQEBAgEBAgQDAQEBAQIQA?=
 =?us-ascii?q?QE7Bw47hk8NjBoBgSSBJgEBAQEBAQEBAQEBAR0CR0QBAQECASMdAQERJgEEC?=
 =?us-ascii?q?wsaAhgOAgJWBgEUAQGCfoIjAQYQAQMQJwe+BoEygQGCDAEBBtprHywiXYFsC?=
 =?us-ascii?q?RWBCi4BhXOCcAGFYxo7g0t6Jw+BVUSBPAuCQjg+hEN8gmCCaoImgQyCUJd1U?=
 =?us-ascii?q?ngcA1ksAVUTFwsHBYElQwMqLy0jSwUtHYEjOw8IER5YGwYFEiAqQENbgRKBA?=
 =?us-ascii?q?1uBKyZdAQIfRC0VgXUCglCBIwJbAgFGQQ4HRVMJJUMSRyQiCBIJARMaLAqBG?=
 =?us-ascii?q?jU8CSYEOxUMWwwLGgUZRwgCCwIMcSgREBMdHCQvBRcmPBsHgQwnHBoWDgIlB?=
 =?us-ascii?q?hMfC4ECGAUHZgcVJyhtPTcKCxkEPZZCgxoImkmMcKJ+NAeCOYFtgWkMn3IGE?=
 =?us-ascii?q?y+DcQGTYhCTD5kII6kogX8jgVwzGiSDNlADGQ+OIoQ1yFNHMj0CBwIHDgMLh?=
 =?us-ascii?q?UQBAYxWgU4BAQ?=
IronPort-PHdr: A9a23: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
IronPort-Data: A9a23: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
IronPort-HdrOrdr: A9a23:qWoi6KC9rOr3/E/lHelD55DYdb4zR+YMi2TDGXoBLCC9Afbo8f
 xG+85rryMc6QxhI03I/OrsBICsY1P5rtpO4YcXNaq/RwWOggCVxe5ZjLcKrweQYhEWs9QtrZ
 uIEJIfNDSTNzZHpOL3+hOxHdpl4N6c7aiuj+u29R1QpGhRAskO0+46MHf+LqQcfnggOXNWLu
 v/2uN6h36HZWkdaNi9C0IIRu7ZurTw5e3biFI9dn0aABLlt0LU1FcWKWnl4v+UPgki/Ysf
X-Talos-CUID: 9a23:+RPOiGx/WImYBMNuqW+gBgVNN+4YWFiMl0v9YFCkOEJSFJfJVG+5rfY=
X-Talos-MUID: 9a23:mvD/4AVUx3LBw2jq/GPW2hs9Oppo2antLmwQvcsigc2gHBUlbg==
X-IronPort-Anti-Spam-Filtered: true
X-IronPort-AV: E=Sophos;i="6.29,121,1794870000"; 
   d="scan'208";a="311660132"
X-IronPort-Outbreak-Status: No, level 0, Unknown - Unknown
X-MGA-submission: =?us-ascii?q?MDHsTuPltpD2BaFwKxI5mrh0eWaW+dAh9T8PpC?=
 =?us-ascii?q?X932mbWnQ/ZAsH2SXv7O0CogKrmGlZ4nbH6SlnWtgF2fIlPLIy2YYTPx?=
 =?us-ascii?q?SSfFeRguYjVWH6n5Wgj4sUGxHFH4xZfA+Wjds/tqdSKOhnOYWzSoYt7M?=
 =?us-ascii?q?9bP9uuZf7rbt95UDDrATXwuQ=3D=3D?=
Received: from mout.web.de ([212.227.15.4])
  by mail2-smtp-roc.national.inria.fr with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 22 Dec 2026 18:24:35 +0100
DKIM2-Signature:  i=1; m=1; t=1797960275;
 mf=PE1hcmt1cy5FbGZyaW5nQHdlYi5kZT4=;
 rt=PGNvY2NpQGlucmlhLmZyPg==;
 d=web.de;
 s=s29768273:rsa-sha256:O9ffmUM80kKyAirLCdQM04kXKX9p
   X9mbCinTWgz611ZSuQdB8JtlzzzHGWib2mK+75cRfuSpLQM5S/sR7d3zwkBXcugDNdXwIxsdTV1
   jMm1C877zydxPSqn8RihvvLaKdj7gQ5yD9E9gwTPqE7UcO9GpSf389VWXrVw3WQPa8eFRB40aOk
   mPJEKF/9qKBO1oVoGNpWrBp4xVRmRyTVvX4+uUJYaeVZq7XRKsU6PpexG/B182mUcQqLhoCSEK5
   dAUjy2bzhFvgrsw5GAnXYA0RgRfVLWCEU/q3ledCwl3o423DgDSSd3Iv6Gn2up7jhiNNQ8dl4FB
   X2PH1SglKNPR6g==;
Message-Instance:  m=1;
 h=sha256:
   Uuqwe30tRQvN5S/DZkmE86iAHKePBAGSq+gccENWpNk=:
   zVS8egWREFsLNaNJkUqy5E28xGpqT+vyH9UTEzLt+Ag=,
  sha512:
   W5+2JfzKrtqiOUafkU4ezqfKQdzEGJtcqaj9wvYdeuJMxQ9dUf8GxZ5Gxgdw2V7wNCwXIrmQRmADxPmtDJ85DA==:
   VPmnb+OpASh9Tc4Kqv/T78VOOqzuElbh4g+8R5sa1xBiqJcCTuJM6Bv7lObQbKEA/2y7YiNX9y6kCDtSQk3QpA==;
X-UI-Sender-Class: 814a7b36-bfc1-4dae-8640-3722d8ec6cd6
Received: from client.hidden.invalid by smtp.web.de (mrweb006
 [213.165.67.108]) with ESMTPSA (Nemesis) id 1MK574-1xw5NH22YQ-00Lybi; Tue, 22
 Dec 2026 18:24:09 +0100
Message-ID: <bd6d0b70-d267-4756-8260-b1b361c29251@web.de>
Date: Tue, 22 Dec 2026 18:24:05 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
To: Prasanna Kumar T S M <ptsm@linux.microsoft.com>, cocci@inria.fr
Cc: LKML <linux-kernel@vger.kernel.org>, kernel-janitors@vger.kernel.org,
 Julia Lawall <Julia.Lawall@inria.fr>, Nicolas Palix <nicolas.palix@imag.fr>,
 Peter Zijlstra <peterz@infradead.org>,
 "Srivatsa S. Bhat" <srivatsa@csail.mit.edu>,
 Thomas Gleixner <tglx@kernel.org>
References: <c2e76410-8fc2-494c-9fff-655dbcc6a920@linux.microsoft.com>
Content-Language: en-GB, de-DE
From: Markus Elfring <Markus.Elfring@web.de>
In-Reply-To: <c2e76410-8fc2-494c-9fff-655dbcc6a920@linux.microsoft.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:vfkdAAFsIE4U9TtvCp9TgSiaRERK3mN9U9D62ztmU+8s+XCvAUQ
 943bAfBG1e8Mf2QwAPR+3z8HDUwbF1amanOUlhwP/Ys3CnUqYjGnYBVb615VjN9nVAr3Q4U
 hDuZjx8gBg5mi2sR00W858dLW+kS7EcMN0oxGG7Mdw8HsBO/jzVghumSeCwI/TKBYgFg1sS
 Njdcy0GclU0fQqNT0wcCA==
UI-OutboundReport: notjunk:1;M01:P0:gpaVfPjntvs=;uqrFtaMmNviOGfLSd/O5G/QT+Xi
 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
 Xc7vrihuqGNacGakUtAsE=
X-Validation-by: julia.lawall@inria.fr
Subject: Re: [cocci] [PATCH v2] scripts/coccinelle: add check for cpuhp
 state name suffixes
Reply-To: Markus Elfring <Markus.Elfring@web.de>
X-Loop: cocci@inria.fr
X-Sequence: 3853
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
Archived-At: <https://sympa.inria.fr/sympa/msg/cocci/2026-12/1pdSsQdm35a7VMASdcH2eg>
X-Spam-Status: No, score=-2.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> Is Python usage not preferred for this?

Further case distinctions can be clarified better, can't they?


>                                                                 I would=
=20
> like to understand whether this cocci check is useful.

You invested some development efforts. Thus it seems that you would find
such a source code analysis approach helpful for you to some degree.
It is probably more challenging to achieve a wider application in a safe
and efficient way.

Regards,
Markus
