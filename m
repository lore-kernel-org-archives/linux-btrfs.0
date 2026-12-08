Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796730862;
	b=C4TvqZVqQmrJ+I6Nhfa6TThCJyEtFN//tntp1LSR4BdBeVo6a8hHuFKCs2RL7+ytNOLE
	 b5gb0xbqqIN8jQLfG7k05lkT1/5S9akHD3ZozMVoYndKcGMLEgInKfr/L6i/IAUl6IAVs
	 beS7moWVZJWKXFCLIFalpZDWFC8gvQ4Waw9G5q52LPLbyT4wVxX5E1OvBnkhcxLlhFiKf
	 GCVhRL6AFxUIuvqLRGLebFH9UYMa1O4G/YOcYe3a66GwAue5X+QyfjHk3Mh0AQkBT+36q
	 nSrSISzvQmm/KKx9fu6eDyAbQmuY95m7oWaGUWx9RvcIcr6dVb9OuMSHop0k7WVgkaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796730862;
	h=Received:DKIM-Signature:Received:X-Gm-Message-State:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:
	 X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=5tIfww5+8hMDX0MT37QXZxOO8LwpcggKcb1OLmLv8DU=;
	b=oJPjbtFqPvUExlfHYgd3Zzb49+noa5YNE/pwTdpHg3w3YjUOASTnNetehXQNG8Axrey5
	 voZgvDDsf1rL5LrHsVEC6AhZQH/xVuv1qsF9YfCt6Nsc+C006U+hK98Ml3aSj6Lyx2kr+
	 2bRynI98vE1pHwuvKSuMSkKZOAQ07W1cWXgmUkpWElTENgAvTZuNpsMrnInYpep0KrI0V
	 WqJglu96bKnSyNAxaiRz6rSmG/pGddEvsJ2fJ9pZiv69GR0nm4IRFMrW/0pP9fR6DO0j+
	 Z6hJ1w7efV+SO3hU4aM1FTSE871BcwEbqWgwAUzn/Q1ETwtrVylDGyIpJqTFQjDi+mQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AuUnkAe2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15FD8606A31D
	for <linux-btrfs@vger.kernel.org>; Tue,  8 Dec 2026 11:54:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AuUnkAe2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E762B1F00A14
	for <linux-btrfs@vger.kernel.org>; Tue,  8 Dec 2026 11:54:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796730861;
	bh=5tIfww5+8hMDX0MT37QXZxOO8LwpcggKcb1OLmLv8DU=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=AuUnkAe2KAhZxy4JQ8g5WfEQCMDUfLgrvkU7X+LoU1mHmlj9kn+WtwOc9T28JZECU
	 SnU+D0BzJYzYgsQ+ZmnpmyBbJ429sUdLaugHQ5zgophqffrDOlfhzjR9rH9AiAnWPq
	 lsld62VXnS5xSfMOzZHvnTk6ewa/j4GrPfmou0UAAtarZomvcPFuFvHbnOG/c7fiER
	 GZjfZ04evDSq+/Uto1aFZ595VabV5sJ4Qaj1qChZFSWzqOR5gy6q1Cz4f4YwbNPHXP
	 08Y+NXDXJvq/8m+lChb0t8vpo1AcCmwApbQA1aqkVx2VRn+cWdLWBuVV1ZlcWdJgKU
	 u/KUiGqEy6CSw==
Received: by mail-lj1-f172.google.com with SMTP id 38308e7fff4ca-3ae85add4dcso32991331fa.1
        for <linux-btrfs@vger.kernel.org>; Tue, 08 Dec 2026 03:54:21 -0800 (PST)
X-Gm-Message-State: AB4q+uF2fGNeul9SuLnleNxYpUAZNRpW3CEBHjMp3jjLyUF5RUn6qbM/
	owgyDdkHwygD4docacQY5ZMZmk3iRwNtjcGeQnC52AOoBr7MCcTVuv7ayCARSnxEcRIAvjV/EAY
	yH4dd+MH6RGBGTUyUsG+rNIchjdH7a9M=
X-Received: by 2002:a2e:9a0b:0:b0:3a3:3170:5420 with SMTP id
 38308e7fff4ca-3b0040bd51dmr33886521fa.3.1796730860334; Tue, 08 Dec 2026
 03:54:20 -0800 (PST)
X-Mailing-List: linux-btrfs@vger.kernel.org
List-Id: <linux-btrfs.vger.kernel.org>
List-Post: <mailto:linux-btrfs@vger.kernel.org>
List-Help: <mailto:linux-btrfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-btrfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-btrfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-btrfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261208101723.2979468-1-johannes.thumshirn@wdc.com> <1ea3d7b4-36ed-4e6c-bac6-346d394008bb@wdc.com>
In-Reply-To: <1ea3d7b4-36ed-4e6c-bac6-346d394008bb@wdc.com>
From: Filipe Manana <fdmanana@kernel.org>
Date: Tue, 8 Dec 2026 11:53:43 +0000
X-Gmail-Original-Message-ID: <CAL3q7H7LKzjDtT733gMm4+9dGgsfDox_ADVc6-jy0ri8n0KrwQ@mail.gmail.com>
X-Gm-Features: Aa3M54oKLNFkq2sFhjMFGjGISHcx4NMY5GZmrh0lmmblvkbq7WNSXXHb_bqKunw
Message-ID: <CAL3q7H7LKzjDtT733gMm4+9dGgsfDox_ADVc6-jy0ri8n0KrwQ@mail.gmail.com>
Subject: Re: [PATCH] btrfs: fix circular dependency between cleaner and
 delayed iputs
To: Johannes Thumshirn <johannes.thumshirn@wdc.com>
Cc: linux-btrfs@vger.kernel.org, David Sterba <dsterba@suse.com>, 
	Naohiro Aota <naohiro.aota@wdc.com>, Shinichiro Kawasaki <shinichiro.kawasaki@wdc.com>, 
	Filipe Manana <fdmanana@suse.com>, Qu Wenruo <wqu@suse.com>, Boris Burkov <boris@bur.io>, 
	"Shin'ichiro Kawasaki" <sinichiro.kawasaki@wdc.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 8, 2026 at 11:44=E2=80=AFAM Johannes Thumshirn
<johannes.thumshirn@wdc.com> wrote:
>
> On 08.12.26 11:17, Johannes Thumshirn wrote:
> > Fixes: 0d9764f6d0fb ("btrfs: move reserve_metadata_bytes and supporting=
 code to space-info.c")
>
> Sashiko points out this should be:
>
> Fixes: 034f784d7cab ("btrfs: replace cleaner_delayed_iput_mutex with a
> waitqueue")
>
> and
> > +     while (atomic_read(&fs_info->nr_delayed_iputs)) {
> > +             btrfs_run_delayed_iputs(fs_info);
> > +             if (wait_event_killable(fs_info->delayed_iputs_wait,
> > +                                     !atomic_read(&fs_info->nr_delayed=
_iputs) ||
> > +                                     !list_empty_careful(&fs_info->del=
ayed_iputs)))
>
> list_empty_careful() isn't race free here. I'll send a v2 shortly.

There are a few confusing things in the change log too:

"btrfs_wait_on_delayed_iputs() also waits for iputs queued after it
started waiting, but those iputs depend on the cleaner, which in case is
waiting for the delayed iputs, causing a circular dependency and thus a
hung task. This can be triggered i.e. by fstests generic/751.

Instead of only waiting for iputs that have already been queued when
entering btrfs_wait_on_delayed_iputs(), wait for the whole list to be
drained in btrfs_wait_on_delayed_iputs() to get the worker moving again
and free space."

So first it says btrfs_wait_on_delayed_iputs() waits for iputs queued after=
 it.
But the second paragraph says that it only waits for iputs that had
already been queued before.

So this is a contradiction.

Also, it's not clear to me where the circular dependency is.
It says the iputs depend on the cleaner (true, it runs delayed iputs),
but then it says the cleaner is waiting for delayed iputs?
Where does it do that?

Do you have any stack traces to add to the changelog as well?

Thanks.

>
> > +                     return -EINTR;
> > +     }
> > +
> >       return 0;
> >   }
> >
>
>
