Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796669880;
	b=xU57DTIth/hSwDjn3U838VRlfPtFzGGIuL3m6RYxB6pwH8loml5jw6owoC1/ZvEcnp9D
	 sb0vqRsiaOpsXp/ESLvLGaVcm78IIFGGnrOCbeENPuUDY6ONznrCK4vfm8sh63Fic981P
	 vs2nr5PpVy8oe/9gykg4CrgegbBm7CgvamUiB/08dNd/01tbyHI1HI32MBDQ8uvStYZsR
	 09UcGWSaQ0yrxtxl8+U6Y1eZhfkUS7Qqdv8orVZC1Yrm28Gj5er5TB1WqKjHHtQ6RCTPz
	 tLHPRxcF8aBpWfkIoWEIJzYiEYks+mUsvVPmp4W/pZ+ir1rmI6o1gQMzvovtu1jNRkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796669880;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=RfXQ7t5qfmWipMlGqWBZ/jHuQi6VoyEp+ZpXQWG2YMI=;
	b=PeB5wAn5KSuW7scRvwnX98JE1D2Bn8w8fgx+wZ/1wcyVWN7p6j2IAfL9hiPTZNvlZGY1
	 3FQ2rMaNdLgo8+jZ8JBpbpLNCJI21UCJp/jNcI1g6JtpGzjsoWaKNEYsIZ2Wf5ElJJdFW
	 Q8OedDBK4UXYgEu02D43Ov9w2LiCxYFd46F8gNroJdYYlBNUp6YON2wo/0ratm5b9slTo
	 jUp1l7Mmd3jw2BQLr8Bkn5kDvTPgieZvbpVThFaTdGh6IlatovMyUwng/ek1GptXBrrsw
	 9sJH4TRz3yebXEsJCLiTmXWKNttPu5GcSeeShc2RS244SBCVsUFI/xSoR/3SwDUtndA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KLgBEp0o;
	arc=none smtp.remote-ip=209.85.210.42
Received: from mail-ot1-f42.google.com (mail-ot1-f42.google.com [209.85.210.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 344EB606A32F
	for <linux-btrfs@vger.kernel.org>; Mon,  7 Dec 2026 18:58:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 344EB606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KLgBEp0o
Received: by mail-ot1-f42.google.com with SMTP id 46e09a7af769-8470d7d430fso1846527a34.3
        for <linux-btrfs@vger.kernel.org>; Mon, 07 Dec 2026 10:57:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796669879; x=1797274679; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RfXQ7t5qfmWipMlGqWBZ/jHuQi6VoyEp+ZpXQWG2YMI=;
        b=KLgBEp0oGTBl++Jfcche1LKikhLdYYKT9v3KYs6dfzUhWENBAKle9IdD1O9yHIamXC
         r4Aai1KOP0vGGBv1CYSzgmBSeeS7QFkQs2+/ioicvtwBRoBX7HtkE+y1P5rglY/xGIfZ
         7VEaHVDHfpR0bO9St/gMJQZvYnF/y4rgES3wrhTYMjQMQiqXy5fXCBkCrOGxj2Bwus+B
         IyAcxV0+EM5HXEl+y6yBsH7fp+8yzfgdGkYK9Q1WLv4s0jJ7geRiwPV0TVKunQ9viuHj
         xWUpfwM98QBL1T6C5TZgigL3J7dSCElFNMI/GOaWxQxfrGrGjfpST2htBcjkgrVpFCO1
         p4kw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796669879; x=1797274679;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=RfXQ7t5qfmWipMlGqWBZ/jHuQi6VoyEp+ZpXQWG2YMI=;
        b=u3SAUZuhlKpH+ZN//5e5I6LfDx2u4kmBoib5vpkgmcwY7MikHJNcGBPV/ltHlYN+xY
         SrU6/8rJeDWU5HwEGCbbGmGytlQuWNo7h5mt0PZcpz95XhxUvTWwkgMXgsH5WhaadK8b
         uxRaTtNOEO+DQvTidQQmTSblnUaYw9H2V7dWlo81vkt1d/yjp7vvQf1qlj10+1zcBo8T
         lhvgOs8fP9dCP5Tw5sJe7g0LOywYND0Vf0zzcH78O9EEuEcdagyGNO6un1+XAcE78FgR
         elR3Te1PlaWFG+ZbxzMFnJDoWqc657w07aDK6lfjqgWxj+8clhq3sPoRMs5kWjkDomio
         Jb3Q==
X-Gm-Message-State: APuU4Z8Of+Ne7qrODc6GZDX3OW4PW3MW6f/PsCjZ1I9XGnWl9Otl+INo
	6cD62QDujjNdcDsx96c/vVnvTytj7qq9hd3Vt9u68LaPI3AAjQCUirgD
X-Gm-Gg: AZFdTZdlt5iZxm0nS6m6PW7tvQCmGZn3AgGPKRk4HYWud2m3hhVhTH3tz/KYV9tcEGP
	HzbxfrQDdXCedzGEtfureydGh4rMZn3iL1WMRpZpTNc7D6bFkTY6WGrCBzAYIThFapdx9xOgZMG
	bTAZEKKkZacYbA1EZa19JrQgRCFu0DYe5RFgY9mkWQYwg0bGdGnNItb/eeQHM3SYV1oygt7rdZv
	F6ohg/EpWuuh5tb79O9B7JWzeAIeh0V4a/iRnz5rugBAMpZMsN/SyPHhlssAlngZ3uOkLBwuSK4
	hUF2UshHul+AiWHgog/ZTBYIT/V/Qr4sbLIkutJvgyUt8ky4dq3uhHqu54kM3MRekib+55I9FzJ
	I2zjleOzI+Y/Wj4sWE2W+eCn+JgQNkFZYE1Jt7rJkrVVHS9Wsc53AQzDxlD36eN7zdQKtcVBtTg
	0U30xySxJEd6Epu/vIHLDqDYu/xWk8eQ1v8ALRUtjz8H1JDG5LNkTmlsf1HlcrUQI1Fi9tEdnE7
	r5B7+jwDUQoKIH6Q0G+1+UqIA4QVodMiJHMw0qI+iJeanpF3HyQdgUGmSUIveQUgjiY3ZOpM7zz
	tUZH+Z706rn0uuzYRlk6bkw=
X-Received: by 2002:a05:6808:4f2c:b0:504:5fe1:c8d4 with SMTP id 5614622812f47-57f2082ef3dmr10428576b6e.59.1796669878992;
        Mon, 07 Dec 2026 10:57:58 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:53::])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57f1f4316d6sm8434430b6e.2.2026.12.07.10.57.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 10:57:58 -0800 (PST)
From: Vlad Poenaru <vlad.wing@gmail.com>
To: Filipe Manana <fdmanana@kernel.org>
Cc: linux-btrfs@vger.kernel.org,
	David Sterba <dsterba@suse.com>,
	Chris Mason <mason@kernel.org>,
	Josef Bacik <josef@toxicpanda.com>,
	Filipe Manana <fdmanana@suse.com>,
	kernel-team@meta.com
Subject: Re: [PATCH] btrfs: pass the extent map to btrfs_submit_compressed_read()
Date: Mon,  7 Dec 2026 10:57:52 -0800
Message-ID: <20261207185752.2117389-1-vlad.wing@gmail.com>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <CAL3q7H4cm=i3C2YzJ+9xQb56ePKC4aDRnsnp0wkRp5G=ncoY7w@mail.gmail.com>
References: <CAL3q7H4cm=i3C2YzJ+9xQb56ePKC4aDRnsnp0wkRp5G=ncoY7w@mail.gmail.com>
X-Mailing-List: linux-btrfs@vger.kernel.org
List-Id: <linux-btrfs.vger.kernel.org>
List-Post: <mailto:linux-btrfs@vger.kernel.org>
List-Help: <mailto:linux-btrfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-btrfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-btrfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-btrfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Mon, Dec 7, 2026 at 5:23 PM Filipe Manana <fdmanana@kernel.org> wrote:
> > -        * Just extent_map::start will be enough, as they are unique
> > -        * inside the same inode.
>
> Why did you remove this part of the comment?
>
> Nothing in the patch changes how last_em_start is used.

You're right, it should stay. I took the new pointer check to mean the
start was no longer enough, but it still is for what last_em_start
does. The pointer check is there because the bio is now submitted with
the extent map its blocks were added under, and a map dropped and read
again keeps its start.

I'll send a v2 that restores the comment and makes em const, unless
you'd rather fold both in when you apply it.

Sashiko asks whether last_em_start and force_bio_submit are still
needed. I don't think they are, since two ranges with different starts
also have different maps. I'd keep them in this fix and remove them in
a follow-up, so the stable backport stays small.

Thanks for the review.
