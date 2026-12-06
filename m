Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796515342;
	b=0jxh9IlvKR55QBBdTK3pD35Q2r85Gsh/qVXk7aIAyLNaMNcdzOaVX95SKNJ7FuM1yinD
	 1FhRWsCIgiorf1wGxdbvMPdRJblez9XOHoY1ImCsipMd8BqEnBx8Wcb+XOaNRIgV4/uYY
	 PmZc7srwTM6Z4z0BMu/TQpLix7zTKl/0AIAOO92drurWHd3jV+ghegHuwJy6WrarR3kIQ
	 tbzGUwBaH8dpB0Kuz+8nnowIE35xbxSWGurJJVCvth1fSm4wnMMfgzA1Fu6LVjs1ygK0r
	 AKHLi1e3d5eq4azti3dZxMIb2intgkBk2q6NICKJYT5LvmrD6dD4LXgiTKZgXbThKfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796515342;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:X-Forwarded-Encrypted:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=LWtV90b3+d+gC3dyaFxlilxjreQSxC/EG9Ta5WS6gCo=;
	b=grhv947Hetnvzg6R0aR6/BtF/au3t7N1mPXehYY/EPNkYAbKjsULdlFqskFNWNx4Bp1b
	 ZZA2WmwoNEf+5lUTrI+nQoyDXRbUTRh8HddwI780gXlZtT8+cILoeb+zg87dbxvWn+hUA
	 Du2H7iDj5xHacb1Mi3fMsP50aUYgXeLSFpGMl6ruocZX/DJErf8IKAiC1ZPBJlfnECj7L
	 d5J54pQxKi91ykI+H1wtmpaguSFbfJOMSakKUKzoKVx/x6hS4mRjy1YzYHqSeEuwz9keB
	 KyNEc9qSc/pd9kUWTE6vizG062wkFyODFa+3dm48nkbHqgjKBab8POb2MpiXu7Ctu/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=linux-foundation.org;
	spf=pass smtp.mailfrom=linuxfoundation.org;
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=IceKDbP1;
	arc=none smtp.remote-ip=209.85.208.50
Received: from mail-ed1-f50.google.com (mail-ed1-f50.google.com [209.85.208.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14125606A31F
	for <linux-btrfs@vger.kernel.org>; Sun,  6 Dec 2026 00:02:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 14125606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=linux-foundation.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=IceKDbP1
Received: by mail-ed1-f50.google.com with SMTP id 4fb4d7f45d1cf-6b547d6c07bso2618539a12.1
        for <linux-btrfs@vger.kernel.org>; Sat, 05 Dec 2026 16:02:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linux-foundation.org; s=google; t=1796515339; x=1797120139; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LWtV90b3+d+gC3dyaFxlilxjreQSxC/EG9Ta5WS6gCo=;
        b=IceKDbP1tM33PvGbn6gA2zWMetz+uGikYw9t5RbVieEt4T7k+Xc6O0Qn7v7dDS+mm4
         0ZDrovwFRJrm6ILG+ReYGVwKlwsrXUGOc/ZG82mPkzhL6s2hcemH71nHF9ooHlsSlX2g
         JX+1Gw7b5qGgvW/sQZ1DHFJ/zYPRztT/Rys3I=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796515339; x=1797120139;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=LWtV90b3+d+gC3dyaFxlilxjreQSxC/EG9Ta5WS6gCo=;
        b=yzmZ5TgNLjsqyQHYef29yyeW0RrPaQshWhzC8mJGsa/cBRj2pYSXTBCtGz2Ga9LFps
         ZcRDDJfYK38YuRTGmw4M5p66Vcz2wLhtaXW8k+cLGYdjEWK4dOroSP53mp00rpA3+mxl
         sBjGpd31SFomPgMA+v+k6wfwC8aPMgF/sjll3hd1ky4HT/Fk7I6aO5K64dg+WAf3Qj3i
         c+tj6Z6BwTocGn0t0jGZOGv1A6KMN53t0EGNwOrSK9EhtDPl0sTl9MPufaub9QdEE6a1
         EBYB2h/lkmR71+o1cNj9qzuuMsFwSfhWDsRNME1g7K7qQlgMMbb2eavWK/5qC0dmVm5q
         qJsw==
X-Forwarded-Encrypted: i=1; AL+hErG6ujeMcrzBrhah+hR9pV+oEZ8IBQkuR//qtAfsy7x9SA0Myngj18ax5iYpkbJJrr4JbW6Fx57UJXY1UQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z9MWX7CSIdGk0l09edHF0fsjUCyR8KGz0Q666swRrdUi5uWdf9p
	hnc1cGuPvX5pZjH8H8JXC7KTozj0tlH/vIFruOPF10TdWIg5hzuGCkiZcxY4qqy4O/5By3Aedei
	hrkbAqr0=
X-Gm-Gg: AZFdTZd2IYIDTpttqpb1KeqH6or6r4JNqKHB0wQQvxKPHgq77+MaDutb72vI9XM+Ake
	2fBMbR1C4py/2SytvlffSyih+ihl0sTcIpOXAfxRHJDjYFPLW9ijk09tdo8XxHdHeqapkDgqhMd
	YOQp5eUI8HfI6Df2qVmj6+g4i3pI8Y65tmvpbVMoI6C7rEh9FH16M8xBvyEJtBnl5Ko/F+johVV
	kLKkFYO1CNsiWvKoN1fVo2gyiyohyS2c1CdD4eseMOB9ET3kXNB+oAUAtEpOzVKXbdswR40enJC
	hYqR34gBBt4ybx/Ly2kweSe6sPhA7neLAf8kgQtZclf3lGzocUcLonwgNwjLHJFKwsu02pDvI+t
	y9pl8X6E3H5gb03n13zBprb638nYSvfGCCPiUKV0IfjCWjB2XgFfGCo2eh8KH3y/tEzqqQRp6z/
	tnM2TIo7FEgKIKhYDXQuw14xzXqUUd8e9OUjXfCmLhLIySNHgBPwXEgxrGIFwhyJxbkPZ2Metnf
	o4wPfKffvoYRs/+DbhXD7mEoEXQmCPaOaBaU1CQRgxw+eoOSATc2hls7IDqXrbPZ7ebZHWErsUI
	Q6lrwrajK6RTy/T70A89HW4XdAsxHiGHFKUYPhTU1HxP2fkCJWnzWBQzmd9NxDxqey9d+FMPsY0
	Krw==
X-Received: by 2002:a17:907:2da5:b0:c52:76ec:9dde with SMTP id a640c23a62f3a-c5276ec9e81mr309795266b.34.1796515339505;
        Sat, 05 Dec 2026 16:02:19 -0800 (PST)
Received: from mail-ed1-f46.google.com (mail-ed1-f46.google.com. [209.85.208.46])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5543fa04cdsm54669366b.86.2026.12.05.16.02.19
        for <linux-btrfs@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 05 Dec 2026 16:02:19 -0800 (PST)
Received: by mail-ed1-f46.google.com with SMTP id 4fb4d7f45d1cf-6bc91681ccbso2830632a12.3
        for <linux-btrfs@vger.kernel.org>; Sat, 05 Dec 2026 16:02:19 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHIm+lg96WuyxQKKTtpL57EVHnWfZt0GyDuE9duw84ROldctl5R3I0yGG1eQbEhNtOcucWun7PSuwSZ9A==@vger.kernel.org
X-Received: by 2002:a05:6402:5418:b0:6b5:7d7b:8e9b with SMTP id
 4fb4d7f45d1cf-6bcc1a237a7mr4291444a12.39.1796515338864; Sat, 05 Dec 2026
 16:02:18 -0800 (PST)
X-Mailing-List: linux-btrfs@vger.kernel.org
List-Id: <linux-btrfs.vger.kernel.org>
List-Post: <mailto:linux-btrfs@vger.kernel.org>
List-Help: <mailto:linux-btrfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-btrfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-btrfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-btrfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CAHk-=wj=0HmkDTTNoa-BrzVs3cTM_S8r=NnabGGRw35Pbrfy-A@mail.gmail.com>
 <68efd4e3-bf51-4f2f-a43c-8db5b7065c11@suse.com> <CAHk-=wgjkTp3HkMxgECWqGFRDWshvUnErW1h_+A95R2ED7Zcww@mail.gmail.com>
 <CAHk-=wjBDw4fSAkFjJhqnF55i0Nim6exWqTbWBcWiddwDhH8Ew@mail.gmail.com>
 <CAHk-=wjm7K060OUBcTW15043NoOA58R0MTcupNDwnNo_k-xswA@mail.gmail.com> <40b6a315-a8d3-4586-89b8-e3fd9a66f419@suse.com>
In-Reply-To: <40b6a315-a8d3-4586-89b8-e3fd9a66f419@suse.com>
From: Linus Torvalds <torvalds@linux-foundation.org>
Date: Sat, 5 Dec 2026 16:02:02 -0800
X-Gmail-Original-Message-ID: <CAHk-=wg2kW16CZdSNvkcX2HmyUpiU652JBsprehdrAzR_Uzn5w@mail.gmail.com>
X-Gm-Features: Aa3M54phtdtVOO4FRI-1cgU5tAKwJ2BZTwRY4A3i2yYRfcqv6fZuLCK1Ey9nI6Y
Message-ID: <CAHk-=wg2kW16CZdSNvkcX2HmyUpiU652JBsprehdrAzR_Uzn5w@mail.gmail.com>
Subject: Re: [PATCH] btrfs: remove pointless prealloc in btrfs_add_inode_to_root
To: Qu Wenruo <wqu@suse.com>
Cc: David Sterba <dsterba@suse.com>, Chris Mason <mason@kernel.org>, 
	linux-btrfs <linux-btrfs@vger.kernel.org>
Content-Type: text/plain; charset="UTF-8"

On Sat, 5 Dec 2026 at 15:37, Qu Wenruo <wqu@suse.com> wrote:
>
> And unfortunately still wrapped.

Grr. So the only thing that gmail doesn't touch is the unreadable
"text/x-diff" base64-encoded thing.

Lore is happy with it:

   https://lore.kernel.org/all/CAHk-=wgEhAYcd=9TUFgi57=xYZQXpU9o53H7oeGqX7ipE1zJTA@mail.gmail.com/

but the whole email is just one single annoying blob.

.. and for the readable version gmail actually explicitly *temoved* my
"format=fixed" from the content-type line while forwarding it
internally.

            Linus
