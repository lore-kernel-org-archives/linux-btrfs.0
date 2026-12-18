Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797593246;
	b=3+edDsUieLO0syjcupDhazPkadRpuSr5+3KQ2FQc/hMmO6UYgqrQIdnshK8njHm2JY1G
	 1AXkG1RaTdajJczlxMWHcOaCAmyOTFbX3S5FK8NFCFw8slhBiEQkEwSRFfroANqEwSeaa
	 gBygE2hqf5ZWJlO7NJKisMgT2UHRzhoAzlDvK/PExK77IIV0gVVsSIkR/NZ5IegKhE5aP
	 fmLi4U8DiBjThCMeSIRBOKWvCJalgqHj+rQkIb19NkMQqYJyGHiv4vWWzLS2SlP/fnQn6
	 t3mkIdHK0GF0lvlnKXlEfb7loXBGfIefRf6iv1/76oNTwFUM0keFAdtncSWI9MqFQ1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797593246;
	h=Received:DKIM-Signature:Received:X-Gm-Message-State:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:
	 X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=1XBnimEmB3n+oJNTLj9U9uRkzWwgfMv9hi4KfsUnwzI=;
	b=0LUwkSpif9VFt4qe0V491n/2deI1UFkEF7u1WhkdRRT9dL/qB9nfZfTFy/AqcCKlvZpg
	 BWtd6dsaG6MHOooFA7qAfLp/DYfDYtxUnDtqtT4fGYREm+bQZcnM+0P8IZpCaU7LD6FRg
	 VamjZM7+yd+DSxjeV9tSN8IIP6fR/0TKpoy9yBSZBbWqMub0BJRzmP0cdft0s1mx7mOsQ
	 RC52FfXVNN/D/90h5bazCzo17NNljAzumW85TzWBxfDIn4NL5wljuEEWwH5pUfbDZl2UL
	 2iQuCCNcvvIembwNh+gygcXpE5teDGTR5Nc4vcpwbtj7KMCMdNfamWOBdQo4STIn/vg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bhhguruG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 429F0606A69A
	for <linux-btrfs@vger.kernel.org>; Fri, 18 Dec 2026 11:27:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bhhguruG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DBFC21F00ACA
	for <linux-btrfs@vger.kernel.org>; Fri, 18 Dec 2026 11:27:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797593245;
	bh=1XBnimEmB3n+oJNTLj9U9uRkzWwgfMv9hi4KfsUnwzI=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=bhhguruGOHyQSr8TW2gtTRR0xYSe2NiBn0gXjoQoxoCbWyS92W5ZInf73BYorgDp+
	 ubFKEDhi2bYHaSucSo3zSqBlfUkwUaDU0iLbAILyadFL8Fc0KECVSM6BvaXxtaz93E
	 wR2X9CTAosLTd2Zah5Wsf0soX4BX/eePrs1+/HrWir97wi0KelOa3w/N+1vKtycR+M
	 OMJjdBQgnjEbflV1gpfqz3ds3q7yoWrENZDL2RDO/3tSvJIYenXjBUuG9Oqs69j5qK
	 24/NfkVfB7BjpQf5MPrQoxpOpdVcEBXwcmzABmfuxFOcvskNnrjASnR+l111LXyTMU
	 S+cqB8zJfcMjA==
Received: by mail-lf1-f43.google.com with SMTP id 2adb3069b0e04-5c568ad69ddso801904e87.3
        for <linux-btrfs@vger.kernel.org>; Fri, 18 Dec 2026 03:27:25 -0800 (PST)
X-Gm-Message-State: AB4q+uHG84uCoW5SmNBK40+wjhUzK/u4m33Dw+3fXBnbyAW9p3+8qMo3
	YCeDkJnzzgQbPxw411ZmEmKIY3XYdhzmE5egQMz2vAVDDYO5BQ3mltrRVTLyB4wmock1il68z0m
	uNbaNjJXvMQCImU+HnQTcJCtBprJ+st8=
X-Received: by 2002:a05:6512:ba4:b0:5bf:d60a:9802 with SMTP id
 2adb3069b0e04-5c55aee7dadmr1222639e87.18.1797593244300; Fri, 18 Dec 2026
 03:27:24 -0800 (PST)
X-Mailing-List: linux-btrfs@vger.kernel.org
List-Id: <linux-btrfs.vger.kernel.org>
List-Post: <mailto:linux-btrfs@vger.kernel.org>
List-Help: <mailto:linux-btrfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-btrfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-btrfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-btrfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261216191822.1765189-1-johannes.thumshirn@wdc.com> <496520a2-be81-4b49-b5ad-0273007250ef@wdc.com>
In-Reply-To: <496520a2-be81-4b49-b5ad-0273007250ef@wdc.com>
From: Filipe Manana <fdmanana@kernel.org>
Date: Fri, 18 Dec 2026 11:26:48 +0000
X-Gmail-Original-Message-ID: <CAL3q7H7QkxyPN+XQpFEYbM6-uZ-Ou8Z3X3ZX-nqBeimXc_CH6w@mail.gmail.com>
X-Gm-Features: Aa3M54pSotc19hqbFTp_yiWes-1q-8whkwEyXLtHp2b6xeH8ykFxJeGnFWNACkc
Message-ID: <CAL3q7H7QkxyPN+XQpFEYbM6-uZ-Ou8Z3X3ZX-nqBeimXc_CH6w@mail.gmail.com>
Subject: Re: [PATCH v3] btrfs: fix circular dependency between cleaner and
 delayed iputs
To: Johannes Thumshirn <johannes.thumshirn@wdc.com>
Cc: linux-btrfs@vger.kernel.org, Filipe Manana <fdmanana@suse.com>, 
	David Sterba <dsterba@suse.com>, Naohiro Aota <naohiro.aota@wdc.com>, 
	Josef Bacik <josef@toxicpanda.com>, Shinichiro Kawasaki <shinichiro.kawasaki@wdc.com>, 
	Qu Wenruo <wqu@suse.com>, Boris Burkov <boris@bur.io>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 18, 2026 at 10:03=E2=80=AFAM Johannes Thumshirn
<johannes.thumshirn@wdc.com> wrote:
>
> On 12/16/26 8:18 PM, Johannes Thumshirn wrote:
> > btrfs_wait_on_delayed_iputs() waits until nr_delayed_iputs drops to zer=
o.
> > That includes delayed iputs queued after the caller ran
> > btrfs_run_delayed_iputs(), which are normally run by the cleaner.
> >
> > When the async metadata reclaim worker waits there in the
> > RUN_DELAYED_IPUTS flush state while the cleaner waits for a metadata
> > ticket in btrfs_delete_unused_bgs(), neither can make progress: the tic=
ket
> > can only be satisfied by the reclaim worker, and the newly queued iputs
> > can only be run by the cleaner. Unmount then hangs parking the cleaner.
> > Only umount is reported as hung, the reclaim worker and the cleaner sle=
ep
> > in TASK_KILLABLE. Seen with fstests generic/751 on zoned:
> >
> >    kworker/u80:10  btrfs_async_reclaim_metadata_space
> >      btrfs_wait_on_delayed_iputs+0x1b2/0x2c0
> >      flush_space+0x3e8/0x570
> >      do_async_reclaim_metadata_space+0x11b/0x310
> >    btrfs-cleaner
> >      handle_reserve_ticket+0x26b/0x710
> >      reserve_bytes+0x4ae/0xf70
> >      btrfs_reserve_metadata_bytes+0x22/0x370
> >      start_transaction+0x4f8/0x1580
> >      btrfs_delete_unused_bgs+0xa4e/0x2110
> >      cleaner_kthread+0x2f9/0x4a0
> >    umount
> >      kthread_park+0x105/0x180
> >      close_ctree+0x10c/0xaa0
> >
> > Don't wait for delayed iputs in flush_space(). Running the ones queued =
at
> > that moment is enough; iputs run by other tasks free their space later =
and
> > the reclaim loop goes on with the next flush states. Waiting can also l=
oop
> > forever if new delayed iputs keep coming in.
> >
> > Suggested-by: Filipe Manana <fdmanana@suse.com>
> > Fixes: 034f784d7cab ("btrfs: replace cleaner_delayed_iput_mutex with a =
waitqueue")
> > Reported-by: Shin'ichiro Kawasaki <shinichiro.kawasaki@wdc.com>
> > Signed-off-by: Johannes Thumshirn <johannes.thumshirn@wdc.com>
> >
> There's feedback from Sashiko [1]. The race Sashiko describes is real,
> but (at least to me) it is not as trivial as it sounds in the Sashiko
> report and can be done as a later fix in my opinion.

Yes, it's real.
But as I said before, I don't think it's sane for the flusher to run
delayed iputs and then wait for any subsequent queued delayed iputs to
finish until there are none left.
In theory, a workload that keeps adding delayed iputs is possible, so
fs_info->nr_delayed_iputs never reaches 0 for a long period.

Furthermore, many of the delayed iputs are not for deleted files
(nlink =3D=3D 0), so they don't release space, making the wait wasted
time.

So having the flusher just run all the delayed iputs is ok. The
flusher also typically goes through the flushing states more than
once, so it runs delayed iputs more than once already.

>
> Regarding the commit message update, that can be done when applying the
> commit.

Sounds good to me.

With the message update:

Reviewed-by: Filipe Manana <fdmanana@suse.com>

Thanks.

>
> [1]
> https://sashiko.dev/#/patchset/20261216191822.1765189-1-johannes.thumshir=
n%40wdc.com
>
>
