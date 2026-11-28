Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795908676;
	b=yitZP41ZMo4/TxN+voOzq9IcOp7nIv097C6Cwh546N3JWLxRkaSSVKQqv7NMf6XbDRS2
	 UOQhP9OcY1WbvBL/jaPG+JK7zbkC2vjci4H+9/Hrh5qxjAPNKPA7UJDwejwmWmz1LwYoZ
	 r8l1qFYClJQ1Z2KXaDPDxsccVUtnccVWTzn8ROCAZfLOU0WVb+CAqCAD7E9IeW4zqAL5g
	 fa7kigs0q9HWgKHJAwCMtvJCOUoCUhYATaqBIbQXdnYk0jpvFVvd4irILmJldaZtNPW01
	 VuANIczVO1T2IJiLeDs9S3PSMN9KVzEegMEpukkhEpoN+czLxdEQWkIK5zIOzIlvbGg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795908676;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=qYId0W8cWtMP6IBRg3GuPb0sSev8YJQm59+zFuEdmL0=;
	b=ZUDa/btOofpQMupziAt10xICEVSx9bmVcULN8XRvdeExh80AQJdEcU4XspTabZpHqYbQ
	 vg4TQuKSthAQ48XqAgeibtkitH/rv9Ui0fYCPsMK7g4IsOf35usywYiYQlaH0nqzQZ5c6
	 Kuu6+0rVWR6yTSh6BOOzq3I8T2LWqHGPMc76wKxSeDlRizgp7ijE0YfhYEO/PG9mDYIXf
	 NLDRBBW5qGn9PH8/JP2IPt6rro76bDy+v6cUARtswsKLlVi4PEoHakABKQ6Aq7ojk2LUa
	 b4uOcSiOWBHWv3nU0nanQZx72WjITOIyidih03GkNErc0vUhmh8nGqJGnfvYUSq+D2g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pjusWCDw;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.46
Received: from mail-dl1-f46.google.com (mail-dl1-f46.google.com [74.125.82.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5948E606A31C
	for <linux-btrfs@vger.kernel.org>; Sat, 28 Nov 2026 23:31:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5948E606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pjusWCDw
Received: by mail-dl1-f46.google.com with SMTP id a92af1059eb24-1b59dfe466bso1691985c88.1
        for <linux-btrfs@vger.kernel.org>; Sat, 28 Nov 2026 15:31:16 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1795908675; cv=none;
        d=google.com; s=arc-20260327;
        b=i35X+YIwWhGZLUNA01SfmtwFYpe+uHr6dgXurEcGX/E/ve0IajML80TpTYBUvJsWt8
         60nRONYa0VQMQz6eC6WPYni99tQJY0ElsmRdcDwgt0YVwToMbiA9MM9LI7WYAG+NQN+o
         hov7n+EaL0ai3qHNSQOi6Us/NofftlrvdLdp8/GNN0Q1zouyEXF3WM/RQfE7QqW+lp4h
         vvcwH6gCZNWq2dqIb4090jrYKlQtNeYnYTdPZmOvjs1jEpd7jO0G44JxRHpLwkYO1ekR
         mqlU3I/LzSfTHzNAq+Y/dumevcrMWxFNfmHcZan3W13UH9J1G5pAPea2houyzh3ItUpw
         uBhQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=qYId0W8cWtMP6IBRg3GuPb0sSev8YJQm59+zFuEdmL0=;
        fh=WPGDzwzbEWz8UYSdL2kJ/nRkzQ9W8DhqNlHZ7A0FTAw=;
        b=EwewE6+Z16k80Dov7G/dTdduLd+MN6du+AzH3dMwkYuZC7Lz4arWstw1sbLM3Hc4Qd
         oG8UW1XJc5zDFQ59WM0VYOekp26AjGEH3gL6KE3j3wocO9jz/5fC69CWvB+NZHjH7FRN
         jtJy8Mk9+AsCtrKYJ4sSAqfWzNThY/Ko2q6p5ywLA7vS1pVuqpv5w5Ibw8Id9+i/b6GB
         u/K4UGso4e7IEtT3TSYKZqeQf2LooG5Gh7KoAXPlEiviNuwtb153GoS88dFpUeIjqh8x
         YS1j6k9qojV72dqKuDC9rNFooM7DqEmjmb16Q5B3tUAI4b2h/Zlwjb5c1yP5zh8+HsfO
         xX3A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795908675; x=1796513475; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qYId0W8cWtMP6IBRg3GuPb0sSev8YJQm59+zFuEdmL0=;
        b=pjusWCDwUpMj/ORR+3XlQ6K1Nr7gvYiMTBQRgaSPCp1D8/+UpK5b8oWdnx9iqRT5XR
         HEb583xfM0L6wXsYy8zohEWTU0f9D2XAFaChbJw7rZupvnBkTpOvmdNzHTv+29uJpXpc
         92oRztJr5JLLDvCiO6DvIYPO9QbJH7ZIr5ou4gRtG/MrdTA279Jmuk/rL5iOL40qS+zL
         JiGwDqrfzu4sDplpoGxZsN6wu/14zCcnluE/GW+cRGD6uzU7deWydhLwqK+bmwuqsf5x
         rtp93mM7YmJnl92f1APEHDV99G3xUTIfM/b9CH7AycOrCNMjMW39c91m+owi1Zxvr+/z
         uO8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795908675; x=1796513475;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=qYId0W8cWtMP6IBRg3GuPb0sSev8YJQm59+zFuEdmL0=;
        b=fKzeBMHom1rDZHyvcqJMWZYVYDwKgWvSq7G6s8J99zGDNbxlIqgAHd0YUk5vAlRXY6
         tk3OyHR+0oOpk1ZrJ0MNmVKOmWaVDofGpeISA/6Vm4UlDjrgB/MEM+Og5LVLRXaPevrQ
         2k3RvBuwsWizRNH/adpwRqB3KXbbBBQAGFuAEy/j7pKriiORZ8eAx8jpGTL/BqJnsudt
         rDwzS2Ye6Fkh2bYu9njpLaErc3H14LyDD0r/c5Z+93KEikH2AuAJZyvUTlRUuVkAz8C0
         zsdTrdzeKH1/NjqwhTjdGHTRhfAo72/qYbgKp4J9ts5uyhkYvYAoCnfZ7K9McwtCrgo3
         e+8A==
X-Forwarded-Encrypted: i=1; AL+hErGvnpv0O9MRFUnKCTTl59nSx9PWLRJ4+QLtOoZ2JpcvrG2Jr2YFzk0Dn/uZEA4tWNa4sxOmcfKh1/4Qsg==@vger.kernel.org
X-Gm-Message-State: APuU4Z81L4wrhqVF+Xiq9EzCLtpB1DxmJkaCJFV5LFu486v/TVEDdLM1
	YLo6EZfsLorxw34sfqFzmCzHdGmMw5swekkPuhE7Z4lu49pHhgHGMclMrjwhHgwAutrgmAskca6
	xAmjLaS8bBXCx1qbxC/OQDEJwfF0LH7Y=
X-Gm-Gg: AZFdTZetv4Ys1K4l241U3xFv9evri9rwCzMiD8UBGHy7BK9Bq0C3opVPIkV/PnWuQuM
	QSirnkhc/vvQhi74iLWQnBOFBhcQJACy83rI/Y4TrysKcUcwU3BQZabNBeciYhfOARbG9M7uFEI
	yDQjjWATz4wyV8+8GJrSE3/sz98iW81Pg29ifM/MzS8YYoYp1gelSCeV20kEgtaiWxEbVP2nBs1
	4icOWrTf1EewrWyywZZKNQH1vP/Fd439wk3yFQova58Rfe+PcyLarVlNqbaQ+2I4eopCUUr0vBt
	oDPY1uW+M2I6wc38Oe+MR2ue7/hqaa8zc6pGuVF8beWw1K7g/lxdiQUCnLo2Vlo1JXZOv4G7F5z
	veaMXtFZldZzsZE7y/NuR3vaY732FWUzzuyppcJhaVXK91/mL1vUfPaySiuIRa//3sthyVQ==
X-Received: by 2002:a05:7022:130d:b0:136:c443:80e5 with SMTP id
 a92af1059eb24-1b5568a15b7mr24597943c88.6.1795908675457; Sat, 28 Nov 2026
 15:31:15 -0800 (PST)
X-Mailing-List: linux-btrfs@vger.kernel.org
List-Id: <linux-btrfs.vger.kernel.org>
List-Post: <mailto:linux-btrfs@vger.kernel.org>
List-Help: <mailto:linux-btrfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-btrfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-btrfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-btrfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261128-btrfs-scrub-write-error-revalidated-v1-1-be9f21eede17@gmail.com>
 <fb362e93-183f-439c-b06b-3769b255ff67@gmx.com>
In-Reply-To: <fb362e93-183f-439c-b06b-3769b255ff67@gmx.com>
From: Wesley Atwell <atwellwea@gmail.com>
Date: Sat, 28 Nov 2026 16:31:04 -0700
X-Gm-Features: Aa3M54qARp6s4cCodxot2G2qLjvfpblr61iAZi6aCwIWsUtVCR-HvlbTkReFTVA
Message-ID: <CAN=sVvygS0ckTy2OgCZ-txn7qtzWiVna_Wde4q9Gfx3OrTHVmQ@mail.gmail.com>
Subject: Re: [PATCH] btrfs: count failed RAID1 scrub repair writes as uncorrectable
To: Qu Wenruo <quwenruo.btrfs@gmx.com>
Cc: Qu Wenruo <wqu@suse.com>, David Sterba <dsterba@suse.com>, Chris Mason <mason@kernel.org>, 
	linux-btrfs@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Qu,

Thanks for reviewing the patch and putting together your subsequent
two-patch series.

Moving the reset into scrub_stripe_reset_bitmaps() is a cleaner
approach, and I appreciate the additional handling of read-only
scrub. Your feedback regarding the unnecessary locking is also
helpful, and I will incorporate it into future contributions.

The AI disclosure and verification details were included in good
faith to follow the kernel's published guidelines:

https://docs.kernel.org/process/generated-content.html
https://docs.kernel.org/process/coding-assistants.html

I recognize that this information could have been presented more
concisely, and I will improve that going forward while maintaining
the transparency encouraged by the documentation.

I welcome technical criticism and recognize that I have more to
learn. I would, however, appreciate keeping future discussions
focused on the technical merits of the contribution rather than
assumptions about my knowledge or abilities.

Ultimately, my objective was to identify genuine defects and
contribute toward improving the kernel. I am glad that the
investigation uncovered two real issues and that your series
addresses both of them.

I have no objection to a better implementation replacing mine.
Getting the defects corrected is more important to me than whose
implementation is ultimately merged.

Since your series addresses both findings, I do not intend to
submit a competing revision.

Thank you for taking the time to address these issues.

Regards,
Wesley
