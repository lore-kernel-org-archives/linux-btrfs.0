Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796676519;
	b=fYM7uEFH4wjwla1yVV9OZQQfpYmUhbaJRK/guLSmPB7Zti11OakPIhlniL355cg15j8c
	 So4x/1yLDpgkZrWz3lGyaauoF6l579aiMUubSGpD5xdXQaL0P6zBaihsfjGYZ2w8a7v9n
	 CfSB0UKjxDIpZ2C0Vb4DOMX7n9fuEXLeSfmoy5bkUFsWSE3l135xa15iY6oIBoMY72Dqz
	 IVnBn4CoVlgusKbui5WDAcgZS9Qgaxtwe40rpDO9EJyLS79RBW1WxZlBlJSuw8TVonDgQ
	 FCSz6IjYCGV7c50pMye5Zctd8lFZN9CdQbY5XBxfDVlltdEgZ8+1J3b0JaqR8SqA3/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796676519;
	h=Received:DKIM-Signature:Received:X-Gm-Message-State:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:
	 X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=stQWwMyD1nTZAi7sTG5ZYnMqErm6eRDFrI7HsGziUSU=;
	b=clbEujo5TKnQ54+91U9VqwPRhmgf/oFjEgjkjHs+JQXSfqcX2100TBejN5ts489m5wJW
	 2/Gs7xgXO4bJfyR9Vgr2aiTHBQ7d8UqG6DWjaPehoGeMIWYvuPREZ0q4lfLUkOm1hDoil
	 wYWSzT/DJ2SVDDcsHNluwr65Uz8id4BEid8QFlPdeFoXnIGMYJDqqHfbDwLusNloM3Sb8
	 k+sF1FgY14n4jIenRw6P5m/qhyQRKYO8zfNuUXpxsG53qP21xUPabR9BU/qjxy8f9TgsW
	 bIM2jW5pNyA+7cDhOuFJ+7ZX/2EkvpsOUR6dzSPTFWMfsZahpeaYGQiC9q1uXkyJFdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Lvfrmafy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5AA0A606A31C
	for <linux-btrfs@vger.kernel.org>; Mon,  7 Dec 2026 20:48:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Lvfrmafy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F07E41F00A06
	for <linux-btrfs@vger.kernel.org>; Mon,  7 Dec 2026 20:48:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796676519;
	bh=stQWwMyD1nTZAi7sTG5ZYnMqErm6eRDFrI7HsGziUSU=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=LvfrmafyLrFOe3fx4i8RQ+1O1YcXRhHajLCxJH5qqlvdX7hqhOowZvnMQdBjcYkGN
	 n9XAXd7WZj1BUz3QuTXAf1UKZEHE38Ty/rvTVl+tNJCtdVStO8ZQ5Bj+5uD8vnmRWI
	 YP+MwDciX2ya6KtaPoF5iaFwcgMvQGaVFr2cLV62r+LFFFjP8h9TTE7TgWFIpPizEW
	 uL9k2oI7JwAiZxMbOvYjjq0gtJpUb4KYP9Wt8+16kbcr9wG0fvBou0Y2o8cD72MZ3i
	 CukDHSIzWxHHyg+pTnypLh/91QPT5bYfHYTiC2FTP8KIuEWHtq7qX+U48qv6anwtkC
	 NROaSv9PFddMQ==
Received: by mail-lf1-f49.google.com with SMTP id 2adb3069b0e04-5c39f13dde3so964774e87.1
        for <linux-btrfs@vger.kernel.org>; Mon, 07 Dec 2026 12:48:38 -0800 (PST)
X-Gm-Message-State: AB4q+uEEzTKkVjirRKzoYMfJoN/hw1wVZxhyIgrHyXNnynFdzfj7dF0C
	b4lBGqyGVcaCbP/WLIXPp1r6Y3OcRRRL7FhFcMcVMkFGzftdTtzKoBPjx/teC8Za0Ukqih8ZM9Y
	4G+1iJ5OXwUUZIJFlunhi5Fq+dt7ML7w=
X-Received: by 2002:a05:6512:3d20:b0:5c3:994a:404f with SMTP id
 2adb3069b0e04-5c3994a421fmr1572473e87.46.1796676517403; Mon, 07 Dec 2026
 12:48:37 -0800 (PST)
X-Mailing-List: linux-btrfs@vger.kernel.org
List-Id: <linux-btrfs.vger.kernel.org>
List-Post: <mailto:linux-btrfs@vger.kernel.org>
List-Help: <mailto:linux-btrfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-btrfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-btrfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-btrfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CAL3q7H4cm=i3C2YzJ+9xQb56ePKC4aDRnsnp0wkRp5G=ncoY7w@mail.gmail.com>
 <20261207185752.2117389-1-vlad.wing@gmail.com>
In-Reply-To: <20261207185752.2117389-1-vlad.wing@gmail.com>
From: Filipe Manana <fdmanana@kernel.org>
Date: Mon, 7 Dec 2026 20:48:01 +0000
X-Gmail-Original-Message-ID: <CAL3q7H7WVPaREhH7zz8zsaF+wz2FC=khyDVP_NSKLM-NZOnhHA@mail.gmail.com>
X-Gm-Features: Aa3M54p-q-f4hfQN2fP4P5mmOOqrE3VV21sDToROZYUKc8MA2AIqA1zd9RBmZ00
Message-ID: <CAL3q7H7WVPaREhH7zz8zsaF+wz2FC=khyDVP_NSKLM-NZOnhHA@mail.gmail.com>
Subject: Re: [PATCH] btrfs: pass the extent map to btrfs_submit_compressed_read()
To: Vlad Poenaru <vlad.wing@gmail.com>
Cc: linux-btrfs@vger.kernel.org, David Sterba <dsterba@suse.com>, 
	Chris Mason <mason@kernel.org>, Josef Bacik <josef@toxicpanda.com>, 
	Filipe Manana <fdmanana@suse.com>, kernel-team@meta.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 7, 2026 at 6:58=E2=80=AFPM Vlad Poenaru <vlad.wing@gmail.com> w=
rote:
>
> On Mon, Dec 7, 2026 at 5:23 PM Filipe Manana <fdmanana@kernel.org> wrote:
> > > -        * Just extent_map::start will be enough, as they are unique
> > > -        * inside the same inode.
> >
> > Why did you remove this part of the comment?
> >
> > Nothing in the patch changes how last_em_start is used.
>
> You're right, it should stay. I took the new pointer check to mean the
> start was no longer enough, but it still is for what last_em_start
> does. The pointer check is there because the bio is now submitted with
> the extent map its blocks were added under, and a map dropped and read
> again keeps its start.
>
> I'll send a v2 that restores the comment and makes em const, unless
> you'd rather fold both in when you apply it.

I'll fold those changes, no need for you to submit another version.

>
> Sashiko asks whether last_em_start and force_bio_submit are still
> needed. I don't think they are, since two ranges with different starts
> also have different maps. I'd keep them in this fix and remove them in
> a follow-up, so the stable backport stays small.

He's correct, I've made the change myself and at least the compress
group of fstests passes.
There's a few fstests I've made years ago that exercise the
last_em_start thing (and that big comment over its use) in
btrfs_do_readpage().

I'll push your patch to for-next (github) tomorrow after some more
testing, alongside with the cleanup to this list.
Thanks.

>
> Thanks for the review.
