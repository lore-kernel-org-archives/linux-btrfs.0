Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796646026;
	b=CtKOb3nte5ktkAJ/nwJbrRj2k8my8M95gLa3Vlu7TbFviXAgbyx4WI/QNSKQMLJptvII
	 f48rngUZB/Ce0Hc65rfFfH+Vk26kPg358ylu3YRhEkARd0SeRHkuUJyOhUIBMLzjIU5c/
	 tlrhO1cMkjhY4U9jFu+tFQ3kTMNEjh9wZjsCQ3EPg9r/F649qlUub+gGmpwlUvR6ZEjBe
	 9VO1K5jzJEj+capeYFEaV/rxgfGtERVHycxNU//KFNibOoCHVi/ESOH7gyM9p0k/jPZUV
	 +w0NtkatGlQWN6R2O/nm28LBZjaIAxTPwnhKnSClHWUcODhmOONI/uMMLrbS7QWWClg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796646026;
	h=Received:DKIM-Signature:Received:X-Gm-Message-State:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:
	 X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=aABzBazth7Dgk7zSCYY2MSOvtRjG3EuwD8Q6ObO3Qow=;
	b=cfF77nUs27LormYI6CqV4ceb1rmefeE+x4K2ZFXRtiTOA+F0Ec5m80I1s6lnMOXJMyLP
	 igrv02S1lxLGWMTIX//uTZnRxSMkgTyxUypW9rYiuduo+DPMrWxpkS449DMIFfN0MmNRf
	 J/zcASuJBJTORDsBAHQM1XB6hVeEzVvF0Y6hwMPUNPRas4nlpkAx+U7xAoisZ+QnxYR04
	 WrhpojYthKwE0H8sLmT9K6plaKJHaQ+G+qUJ3EFIEGm96Cyao9Ft0Db3uBMpv0NnJeRyS
	 TqwufVM9ruqtlgighDlSF3xE9Eh3TCpbt8yKldcd2V+M2ps6Lnc384Liw0Tu4tUcs0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Hh0C+ofE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93D70606A31D
	for <linux-btrfs@vger.kernel.org>; Mon,  7 Dec 2026 12:20:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Hh0C+ofE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3BC981F00A07
	for <linux-btrfs@vger.kernel.org>; Mon,  7 Dec 2026 12:20:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796646026;
	bh=aABzBazth7Dgk7zSCYY2MSOvtRjG3EuwD8Q6ObO3Qow=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=Hh0C+ofEN5n3cn6WnmHoQvC87PLR/iRagpphhBNI33C6KkcZjZuHNnZxaRYTmk/2m
	 2snMjE/jTzTuvypihegjR4enxufXjHvBOZ2jZPjNEeUmjMJ1l6CcJm5tjYyQ6E6xnM
	 CrT8qHFZZyuvhrG52xFSf3QCd28uGMbD0Pm6ktq2dMSo96OpupX5cZBoXLk0jkdRqW
	 tTtNPFwbUP394PJ3LOSdBxJQAqFrI6BJG5JRO8uIetVcG7YRT9VDcprlc1FF2jsNYG
	 +XSAUMty5FEBoLDRfFU4s0kNdXBoGDygHtaGAxt5afEUlCyO1r/GAMjhbI2V7fSAnE
	 8Kj0e3wqtqweQ==
Received: by mail-lj1-f170.google.com with SMTP id 38308e7fff4ca-3b023d545d6so8075071fa.3
        for <linux-btrfs@vger.kernel.org>; Mon, 07 Dec 2026 04:20:26 -0800 (PST)
X-Gm-Message-State: AB4q+uGwqikxwfS3v4HJASD+WUAmH5HrB4RyGjFhClBJmFsqr2wY41BY
	DIUb7sCpQO6viCmx82X81ggHMkCmxuQSh6zrj54FRlS3KcyqUEZ5H1+VCSBjNCSQM99YFqg/vD4
	rNwStCmnPyG93wiS7DKqo5VdZiW32bng=
X-Received: by 2002:a05:6512:2526:b0:5c3:a58a:2c10 with SMTP id
 2adb3069b0e04-5c3a58a2e04mr240128e87.3.1796646024736; Mon, 07 Dec 2026
 04:20:24 -0800 (PST)
X-Mailing-List: linux-btrfs@vger.kernel.org
List-Id: <linux-btrfs.vger.kernel.org>
List-Post: <mailto:linux-btrfs@vger.kernel.org>
List-Help: <mailto:linux-btrfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-btrfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-btrfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-btrfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <be79da3d9b33a421f84a8d23c19612d8318588af.1796319861.git.fdmanana@suse.com>
 <3a6d8884bdf54fd6928297bbb9292313ba86f0e5.1796335078.git.fdmanana@suse.com> <e9fb6430-93b7-44f0-9806-17d3854613b4@wdc.com>
In-Reply-To: <e9fb6430-93b7-44f0-9806-17d3854613b4@wdc.com>
From: Filipe Manana <fdmanana@kernel.org>
Date: Mon, 7 Dec 2026 12:19:47 +0000
X-Gmail-Original-Message-ID: <CAL3q7H4i5z0s6W+SJ1hMoPBCM8CtM=7dJfcWd9==RuOAtaQ_pw@mail.gmail.com>
X-Gm-Features: Aa3M54pvxNSC0Zm0xhNZrWBXuvQB3xxLzUZiBuJ0zy99l6W5JkQf-cfhbanC7HM
Message-ID: <CAL3q7H4i5z0s6W+SJ1hMoPBCM8CtM=7dJfcWd9==RuOAtaQ_pw@mail.gmail.com>
Subject: Re: [PATCH v3] btrfs: detect and warn if we don't log all csum items
 for an extent
To: Johannes Thumshirn <johannes.thumshirn@wdc.com>
Cc: linux-btrfs@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 7, 2026 at 12:14=E2=80=AFPM Johannes Thumshirn
<johannes.thumshirn@wdc.com> wrote:
>
> On 03.12.26 23:28, fdmanana@kernel.org wrote:
> > +static int log_csums_from_csum_root(struct btrfs_trans_handle *trans,
> > +                                 struct btrfs_inode *inode,
> > +                                 u64 start, u64 len)
> > +{
> > +     struct btrfs_root *csum_root;
> > +     LIST_HEAD(ordered_sums);
> > +     u64 logged_len =3D 0;
> > +     int ret;
> > +
> > +     csum_root =3D btrfs_csum_root(trans->fs_info, start);
> > +     if (unlikely(!csum_root)) {
> > +             btrfs_err(trans->fs_info,
> > +                       "missing csum root for extent at bytenr %llu",
> > +                       start);
> > +             return -EUCLEAN;
> > +     }
> > +
> > +     ret =3D btrfs_lookup_csums_list(csum_root, start, start + len - 1=
,
> > +                                   &ordered_sums, false);
> > +     if (ret < 0)
> > +             return ret;
> > +     ret =3D 0;
> > +
> > +     while (!list_empty(&ordered_sums)) {
> > +             struct btrfs_ordered_sum *sums;
> > +
> > +             sums =3D list_first_entry(&ordered_sums, struct btrfs_ord=
ered_sum, list);
> > +             if (!ret) {
> > +                     logged_len +=3D sums->len;
> > +                     ret =3D log_csums(trans, inode, inode->root->log_=
root, sums);
> > +             }
> > +             list_del(&sums->list);
> > +             kfree(sums);
> > +     }
>
> What happens if log_csums() returns an error? That would set ret to say
> -ENOMEM and then we still remove all the sums from the ordered sums
> list, but we don't log them. Am I missing something here?

If log_csums() returns an error we return it from the function and
propagate it up the call chain, so that the fsync fallsback into a
transaction commit (like we do for any other error everywhere in the
fsync path).

>
> > +
> > +     if (!ret && WARN_ON(logged_len < len)) {
> > +             btrfs_warn(trans->fs_info,
> > +"did not find all csums for inode %llu (root %llu), wanted %llu bytes =
found %llu bytes, falling back to transaction commit",
> > +                        btrfs_ino(inode), btrfs_root_id(inode->root),
> > +                        len, logged_len);
> > +             return BTRFS_LOG_FORCE_COMMIT;
> > +     }
>
> Or is it handled with the forced transaction commit here?

No, because this if statement tests "!ret", so we "return ret" below.

I'll split this patch into a patch series since it's large and has
several changes that can be split.

Thanks.
