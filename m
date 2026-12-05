Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796430276;
	b=QQNsSo1a2Bed2CNdROzPEPV/jPNF1fr/4QTcUWj3297oLE4eRhKsSuOUark7ZEHGkyU3
	 5hWBzlRBSQh/l7OgBPY1s4EQjWZIYBGxTs9QJHPuHadEsBQOB8ff7MD2Se/fMbyKzhMeJ
	 OalkTrrXGjuaK9RFCHDDZAe6dHO9nizHD0aTLDwU9yoMzP7vFj+SsatuYdSpdfGqaktn8
	 rVcNPvsyKhMcoHWdLac7CAUzoTg1Rp+KWuJc5CjPTEMFsbNTKe/hDEAQhlGumj+jqAVri
	 7ocmTUdCFsgaH+cxTfWPsB/4AaKSj/XDxN381DTii73T7WwE8sN6DfCY5RTg0yfv6tw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796430276;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To;
	bh=e+CqAu8eHbS+FF5lgF6NHiMM92i1fu/8MsAfMObqv9U=;
	b=gpBrDb4b/SJvd6ZH7M+oG7bVDkr8NXOyWg2PKud8EtTmpSDRplkI3WGS4IAOx/RCKgtz
	 TPsnuAhi5fZPNkZnBLKGrzDyFLPeX0pkTWB11DkL/lYiGMMtmhCcvHsAG1MvH2YlsUB94
	 Czc2YVW7AlU+uvKIztnc45ubPGxuyUcFGq8YhR/kkuvfOahCzFErAsm/8KkFMQzZv2Nm/
	 MbnBKohOqGSBF789B22aTNi1Cw1FJ6diUd2JjsEPsJgVskJ1l3DdyQL36y17Xp7bpCKSk
	 EW5qZXMeMHRtHnB/BMajKwITs4aP6zJZKJbrY1FwdiQ3IyZbihwQieUr+FtF5HddaCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YQAE3I+y;
	arc=none smtp.remote-ip=74.125.82.49
Received: from mail-dl1-f49.google.com (mail-dl1-f49.google.com [74.125.82.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2F3C606A322
	for <linux-btrfs@vger.kernel.org>; Sat,  5 Dec 2026 00:24:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F2F3C606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YQAE3I+y
Received: by mail-dl1-f49.google.com with SMTP id a92af1059eb24-1aefd1bf74aso993079c88.1
        for <linux-btrfs@vger.kernel.org>; Fri, 04 Dec 2026 16:24:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796430275; x=1797035075; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=e+CqAu8eHbS+FF5lgF6NHiMM92i1fu/8MsAfMObqv9U=;
        b=YQAE3I+yczRYy45FgBS/bI1QqmyowMt2lq3spjaMxmjaOn5TJnYWKv5M7qNv//3pVA
         Dk2Ao9jZVP3odvrUAfirk1YtOrmjo9nbR+ztirhpQl1wDFdtnFlXgxuLVXfQC+9VX6fn
         Y8Z7H5InKi4AmTkO3SfTCWi0k9aS3Yzq4Ngk2Tza3vEl9kRC71u+U9/mIwT30LzwqgKe
         7FTaVxGHA81PYDSO+vYAMDJTCIvMXSvkG5VBivxofgVXYzBB7W2mDxAJiCMGEG+54lZG
         38r+vvBB8+/k+YLIadjKOrChaOf1uZ53suF8EYltt2d8tnQQ5wAwd8bHWheNY5U76tZJ
         SCbQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796430275; x=1797035075;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=e+CqAu8eHbS+FF5lgF6NHiMM92i1fu/8MsAfMObqv9U=;
        b=pDhna3hM3o0n8JIpnZ/eiYEQ5/hNlkOhap9JQPqG2hZXd1a81jNL6XK5v2hOKQk5A1
         arIdp9DGp0FrJu2JS8h1So6t1qUCt9ZNUvA90jUaunc6Wt/hc8oVFq+J7/Dy5pjIMlbS
         HsDyq43EZ72cu3Cite1uBuUnxWN4pBUUk35dtIAvofNjQAWYsA+WB2k/3shjxyfVLQYs
         37gOSTVrl+mvwE4jgIuQs/23UCVrlLKQNHJDpnHXPd0cibBwTOO2uHvJAX3XKEeZGp+Y
         UfDDkbn52IQiUIq1BR7ul5FVLyGFCMWult4ejBMdOtj0FSjZBFOF9MiMogJ3CR/Hh6/+
         2abw==
X-Forwarded-Encrypted: i=1; AL+hErH0Wivtnrmc+Yfy5Qiylrvzawy9bSuWTO+tXjr8eT+DjlVwKD7gsRg+r2QudkS7zbAgZb4EdMyvgYUdgg==@vger.kernel.org
X-Gm-Message-State: APuU4Z87xE+uqIca01hHAAW+HUsMrylMWnJuolMK+D1FtyU3iARfRd+g
	2nFvEuVzTlBLUcxwridMEL0s9TYyezb686N9DdE3PNouDGIN7FvSYpl1
X-Gm-Gg: AZFdTZc+VxvUptt99cpPwhkHA7e8ZezvEtKeO2R50fXFKWJk6cE06eUnndA74TtBGpP
	1fAAf8h4PKTRsJCUpXQ5JHSzeEUk0mFL4rMzUG40z5kmS4b7FILAPV4TL/UqFe48xm6F/+lAit3
	McwRVNxLFtQA/mttXFsx50WY31p0tblmLW2n60NgbFXWbGRN0t1HahHNRbetZTZFp4d9lCkwLq5
	gkokF3Po6LqWYjtIeOcLGT7S28qvvAmUB1kK7b+1gaV9XlCNiEKdsGgTc05nv9ZYn5V3My3QdYT
	BJA5q/gT0ljMZnputUfRAi0VuufhiXvkRZpmkhhPyQYYRLBvNElZnIH2RruXsrFBkVi4u0/5nfd
	VC04F/oxutXIicJPh7PD9iS9Onal2rKYmEWmyiKIZqfMH2nmORPHwryucMPfLAa3pSFZ8Ad5ToN
	35Wi8dhj/GjFBDq15KDwHaD4qDPujSoBzdCkZ+G1+nTTCuJhW09R0x/OjiIwnen4Yb0FefTyEw6
	tvOb5E+KFXsJKcmRUbTRnC/LHSveqJGRnFiKRJWh3tAlk9sakCtYQVTIMlm2Gx23iSbwVysjolQ
	A+hxHj97Aij1SUikMBJ0zkQGePDB+mNDzTr131CHbjxdTDqEmgFX123OlDX7WD/OtTJR+dk7Cye
	mg1I4OYutX5DnIaykaEA=
X-Received: by 2002:a05:701b:240d:b0:1ae:d447:6c84 with SMTP id a92af1059eb24-1b5cedcd9bbmr5577200c88.19.1796430274635;
        Fri, 04 Dec 2026 16:24:34 -0800 (PST)
Received: from asvkarthick.localdomain (c-73-235-217-33.hsd1.ca.comcast.net. [73.235.217.33])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d643dbd2sm10883009c88.6.2026.12.04.16.24.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 16:24:34 -0800 (PST)
Date: Fri, 4 Dec 2026 16:24:33 -0800
From: Karthick Kumaran <karthickkumaran.asv@gmail.com>
To: Filipe Manana <fdmanana@kernel.org>
Cc: David Sterba <dsterba@suse.com>, Chris Mason <mason@kernel.org>,
	Boris Burkov <boris@bur.io>, Eric Biggers <ebiggers@google.com>,
	linux-btrfs@vger.kernel.org
Subject: Re: [PATCH] btrfs: release path before ending transaction in verity
 item helpers
Message-ID: <axNZwSs0IhXPwMv_@asvkarthick.localdomain>
References: <20261204-btrfs-verity-release-path-v1-1-4ff9dd47f8e5@gmail.com>
 <CAL3q7H5TGLy1k9yLOSkc8L6kroufxROKkzE1cj6E-bmUNk9eiQ@mail.gmail.com>
X-Mailing-List: linux-btrfs@vger.kernel.org
List-Id: <linux-btrfs.vger.kernel.org>
List-Post: <mailto:linux-btrfs@vger.kernel.org>
List-Help: <mailto:linux-btrfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-btrfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-btrfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-btrfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <CAL3q7H5TGLy1k9yLOSkc8L6kroufxROKkzE1cj6E-bmUNk9eiQ@mail.gmail.com>

On Fri, Dec 04, 2026 at 11:24:06PM +0000, Filipe Manana wrote:
> On Fri, Dec 4, 2026 at 11:15 PM Karthick Kumaran via B4 Relay
> <devnull+karthickkumaran.asv.gmail.com@kernel.org> wrote:
> >
> > From: Karthick Kumaran <karthickkumaran.asv@gmail.com>
> >
> > drop_verity_items() and write_key_bytes() use a BTRFS_PATH_AUTO_FREE
> > path that is only freed when the function returns. Both release the
> > path before btrfs_end_transaction() on their normal per-item path, but
> > not on every exit:
> >
> >  - drop_verity_items() breaks out of its loop when there are no more
> >    items of the given type (path->slots[0] == 0, or the previous key is
> >    for another inode or key type) and calls btrfs_end_transaction()
> >    with the leaf, and possibly upper nodes, still write locked from
> >    btrfs_search_slot(..., cow=1). This is the normal way the loop ends,
> >    so it happens on every fs-verity enable and on every cleanup of a
> >    failed or interrupted enable.
> >
> >  - drop_verity_items() does the same when btrfs_del_items() fails.
> >
> >  - write_key_bytes() does the same when btrfs_insert_empty_item()
> >    fails with -EEXIST, where btrfs_search_slot() found the key and left
> >    the path locked.
> >
> > Tree locks must not be held across btrfs_end_transaction(). It may
> > insert pending block group items, which searches and locks other trees,
> > and it drops the handle's writer count, which lets a waiting commit go
> > ahead. The commit write locks every dirty extent buffer to write it out
> > (lock_extent_buffer_for_io()), and the leaf we still hold is dirty in
> > that transaction, so the committing task blocks on our lock. Today the
> > functions return right after, so the commit only stalls until the path
> > is freed, but it is the same lock inversion that turns into a deadlock
> > as soon as anything that waits for the transaction runs before the path
> > is released. Lockdep does not report it.
> >
> > Tracing drop_verity_items() with the function tracer during 100
> > fs-verity enables shows btrfs_end_transaction() called with the leaf
> > still write locked, which is only unlocked later from btrfs_free_path(),
> > on all 200 drop_verity_items() calls; with this patch on none of them.
> >
> > Found by the Sashiko automated review of linux-btrfs patches.
> >
> > Release the path before ending the transaction on all of these exits.
> > In drop_verity_items() funnel the error exits through the common exit
> > so the release is done in one place.
> >
> > Link: https://sashiko.dev/#/bug/linux-b28e7923-735f-4781-b6d9-ce76311edb53
> > Fixes: 146054090b08 ("btrfs: initial fsverity support")
> > Signed-off-by: Karthick Kumaran <karthickkumaran.asv@gmail.com>
> 
> This was already fixed in for-next by:
> 
> https://lore.kernel.org/linux-btrfs/78a91fbf251780a13130fbebbf09784c26d0b3ff.1795717429.git.fdmanana@suse.com/
> 
> As I told you for the other patch you sent days ago, always develop
> against the latest for-next branch (github) and check the mailing
> list.
> 
> Thanks.
> 

Understood, thanks for pointing that out and for the remainder. I will
make sure to base future work on the for-next branch and check
lore.kernel.org/linux-btrfs

> > ---
> >  fs/btrfs/verity.c | 22 ++++++++++++++++------
> >  1 file changed, 16 insertions(+), 6 deletions(-)
> >
> > diff --git a/fs/btrfs/verity.c b/fs/btrfs/verity.c
> > index 79ace98714ad..4ef2390355ce 100644
> > --- a/fs/btrfs/verity.c
> > +++ b/fs/btrfs/verity.c
> > @@ -154,8 +154,7 @@ static int drop_verity_items(struct btrfs_inode *inode, u8 key_type)
> >                                 break;
> >                         path->slots[0]--;
> >                 } else if (ret < 0) {
> > -                       btrfs_end_transaction(trans);
> > -                       return ret;
> > +                       break;
> >                 }
> >
> >                 btrfs_item_key_to_cpu(path->nodes[0], &key, path->slots[0]);
> > @@ -171,15 +170,20 @@ static int drop_verity_items(struct btrfs_inode *inode, u8 key_type)
> >                  * items
> >                  */
> >                 ret = btrfs_del_items(trans, root, path, path->slots[0], 1);
> > -               if (ret) {
> > -                       btrfs_end_transaction(trans);
> > -                       return ret;
> > -               }
> > +               if (ret)
> > +                       break;
> >                 count++;
> >                 btrfs_release_path(path);
> >                 btrfs_end_transaction(trans);
> >         }
> > +       /*
> > +        * The search above can leave the path holding write locks on the leaf
> > +        * (and possibly upper nodes). Release them before ending the transaction.
> > +        */
> > +       btrfs_release_path(path);
> >         btrfs_end_transaction(trans);
> > +       if (ret < 0)
> > +               return ret;
> >         return count;
> >  }
> >
> > @@ -257,6 +261,12 @@ static int write_key_bytes(struct btrfs_inode *inode, u8 key_type, u64 offset,
> >
> >                 ret = btrfs_insert_empty_item(trans, root, path, &key, copy_bytes);
> >                 if (ret) {
> > +                       /*
> > +                        * On -EEXIST the search succeeded and the path still
> > +                        * holds write locks, release them before ending the
> > +                        * transaction.
> > +                        */
> > +                       btrfs_release_path(path);
> >                         btrfs_end_transaction(trans);
> >                         break;
> >                 }
> >
> > ---
> > base-commit: 14bf1d1d36414abf5f7f5b8e69a1810617c5f22f
> > change-id: 20261204-btrfs-verity-release-path-58fac8d80c2f
> >
> > Best regards,
> > --
> > Karthick Kumaran <karthickkumaran.asv@gmail.com>
> >
> >
> >
